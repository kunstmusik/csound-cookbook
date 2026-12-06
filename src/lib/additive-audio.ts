import { csoundRuntimeUrl } from './csound-runtime';

type AudioStatus = 'off' | 'loading' | 'ready' | 'error';

interface CsoundEngine {
  compileCSD(source: string): Promise<number>;
  getNode(): Promise<AudioNode | undefined>;
  inputMessage(event: string): Promise<number | undefined>;
  once(event: 'realtimePerformanceEnded', listener: () => void): void;
  setControlChannel(channel: string, value: number): Promise<void>;
  setOption(option: string): Promise<number>;
  start(): Promise<number>;
  terminateInstance(): Promise<void>;
}

interface CsoundModule {
  Csound(options: {
    audioContext: AudioContext;
    autoConnect: false;
    useWorker: false;
    useSAB: false;
  }): Promise<CsoundEngine>;
}

interface Playback {
  context: AudioContext;
  output: GainNode;
  engine?: CsoundEngine;
  engineInitializationStarted: boolean;
  ready: boolean;
  notes: Set<number>;
  weights: readonly number[];
  sentWeights: readonly number[];
  weightUpdate?: number;
  cleanup?: Promise<void>;
}

function harmonicWeights(weights: readonly number[]) {
  return Array.from({ length: 16 }, (_, index) => {
    const weight = weights[index] ?? 0;
    return Number.isFinite(weight) ? Math.min(1, Math.max(0, weight)) : 0;
  });
}

async function sendWeights(run: Playback, engine: CsoundEngine) {
  const weights = run.weights;
  await Promise.all(weights.map((weight, index) => {
    if (weight !== run.sentWeights[index]) return engine.setControlChannel(`harmonic${index + 1}`, weight);
  }));
  run.sentWeights = weights;
}

function dispose(run: Playback) {
  run.cleanup ??= (async () => {
    try {
      await run.engine?.terminateInstance();
    } catch (error) {
      console.warn('Csound cleanup failed', error);
    } finally {
      if (run.context.state !== 'closed') {
        await run.context.close().catch((error) => console.warn('Audio context cleanup failed', error));
      }
    }
  })();
  return run.cleanup;
}

export function createAdditiveAudio(onStatus: (status: AudioStatus, detail?: string) => void) {
  let active: Playback | undefined;

  function retire() {
    const run = active;
    active = undefined;
    if (!run) return;

    run.output.gain.value = 0;
    window.clearTimeout(run.weightUpdate);
    // Once worklet setup begins, let the in-flight startup call finish before teardown.
    if (run.ready || !run.engineInitializationStarted) void dispose(run);
  }

  function fail(run: Playback, message: string, error: unknown) {
    if (active !== run) return;
    retire();
    console.error(message, error);
    onStatus('error', message);
  }

  function queueWeights(run: Playback) {
    const engine = run.engine;
    if (!run.ready || !engine || run.weightUpdate !== undefined || run.sentWeights === run.weights) return;

    // Let slider drags settle into one channel update per control interval.
    run.weightUpdate = window.setTimeout(async () => {
      try {
        await sendWeights(run, engine);
      } catch (error) {
        fail(run, 'Couldn’t update the harmonics. Enable audio to try again.', error);
      } finally {
        run.weightUpdate = undefined;
        if (active === run) queueWeights(run);
      }
    }, 32);
  }

  async function start(csd: string, weights: readonly number[]) {
    retire();
    if (!window.isSecureContext || !window.AudioContext || !window.AudioWorkletNode) {
      onStatus('error', 'Browser playback requires Web Audio on HTTPS or localhost.');
      return false;
    }

    let run: Playback | undefined;
    let message = 'Couldn’t start browser audio. Enable audio to try again.';
    onStatus('loading', 'Loading Csound…');

    try {
      const context = new AudioContext({ latencyHint: 'interactive' });
      const output = context.createGain();
      output.gain.value = 0;
      output.connect(context.destination);
      run = {
        context,
        output,
        engineInitializationStarted: false,
        ready: false,
        notes: new Set(),
        weights: harmonicWeights(weights),
        sentWeights: [],
      };
      active = run;

      // Start within the button gesture, before fetching the engine.
      await context.resume();
      if (active !== run) return false;

      message = 'Couldn’t load Csound. Check your connection and try again.';
      const { Csound }: CsoundModule = await import(/* @vite-ignore */ csoundRuntimeUrl);
      if (active !== run) return false;

      message = 'Couldn’t initialize Csound in this browser.';
      run.engineInitializationStarted = true;
      const engine = await Csound({ audioContext: context, autoConnect: false, useWorker: false, useSAB: false });
      run.engine = engine;
      if (active !== run) return false;
      const node = await engine.getNode();
      if (active !== run) return false;
      if (!node) throw new Error('Csound returned no audio node');
      node.connect(output);
      const daemonResult = await engine.setOption('--daemon');
      if (active !== run) return false;
      if (daemonResult !== 0) throw new Error(`Csound rejected daemon mode: ${daemonResult}`);

      message = 'Csound couldn’t compile this example.';
      const compileResult = await engine.compileCSD(csd);
      if (active !== run) return false;
      if (compileResult !== 0) throw new Error(`Csound compiler returned ${compileResult}`);

      message = 'Csound couldn’t initialize the harmonic controls.';
      await engine.setControlChannel('interactive', 1);
      if (active !== run) return false;
      await sendWeights(run, engine);
      if (active !== run) return false;

      const session = run;
      engine.once('realtimePerformanceEnded', () => {
        if (active === session) {
          retire();
          onStatus('off');
        }
      });

      message = 'Csound couldn’t start playing this example.';
      const startResult = await engine.start();
      if (active !== run) return false;
      if (startResult !== 0) throw new Error(`Csound start returned ${startResult}`);

      run.ready = true;
      output.gain.value = 1;
      queueWeights(run);
      onStatus('ready');
      return true;
    } catch (error) {
      if (run) fail(run, message, error);
      else onStatus('error', message);
      return false;
    } finally {
      if (run && !run.ready) void dispose(run);
    }
  }

  function sendNote(run: Playback, event: 'NoteOn' | 'NoteOff', midi: number) {
    void run.engine?.inputMessage(`i "${event}" 0 0 ${midi}`).then((result) => {
      if (typeof result === 'number' && result !== 0) throw new Error(`Csound note event returned ${result}`);
    }).catch((error) => fail(run, 'Csound couldn’t play this note. Enable audio to try again.', error));
  }

  function noteOn(midi: number) {
    const run = active;
    if (!run?.ready || !Number.isInteger(midi) || midi < 0 || midi > 127 || run.notes.has(midi)) return;
    run.notes.add(midi);
    sendNote(run, 'NoteOn', midi);
  }

  function noteOff(midi: number) {
    const run = active;
    if (run?.notes.delete(midi)) sendNote(run, 'NoteOff', midi);
  }

  function updateWeights(weights: readonly number[]) {
    const run = active;
    if (!run) return;
    run.weights = harmonicWeights(weights);
    queueWeights(run);
  }

  function stop() {
    retire();
    onStatus('off');
  }

  return { start, noteOn, noteOff, updateWeights, stop };
}
