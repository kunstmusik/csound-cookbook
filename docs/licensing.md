# Licensing and provenance

These defaults cover original material to the extent Csound Cookbook contributors hold rights they can license. Any third-party material carries its own terms and notices.

| Material | License | What readers can do |
| --- | --- | --- |
| Recipe prose, project documentation, and other original editorial text | [CC BY 4.0](../LICENSES/CC-BY-4.0.txt) | Share or adapt it, including commercially, with appropriate credit, a license link, and an indication of changes. |
| Original runnable recipe code, including the downloadable `.csd` and the same code shown on a page | [MIT-0](../LICENSES/MIT-0.txt) | Use, modify, and redistribute it, including commercially, without a notice or attribution requirement. |
| Original site software | [MIT](../LICENSE) | Use, modify, and redistribute it, including commercially. Include the copyright and permission notice with copies or substantial portions. |

For prose attribution, credit **Csound Cookbook contributors** and any named author credit supplied with the work. Link to the original recipe and license, and indicate changes when applicable. See the [CC BY 4.0 deed](https://creativecommons.org/licenses/by/4.0/).

MIT-0 keeps example reuse simple for readers who paste a snippet into their own work. It is an OSI-approved software license. The site software uses standard MIT, which preserves the notice in redistributions. [OSI on MIT-0](https://opensource.org/license/mit-0) · [OSI on MIT](https://opensource.org/license/mit) · [Creative Commons on software and documentation](https://creativecommons.org/faq/#can-i-apply-a-creative-commons-license-to-software).

## AI-generated and AI-assisted material

Generative AI can draft substantial portions of the site, including recipe prose and source code. Record its role per recipe and keep the public disclosure visible. Record technical checks and human review when they happen. A syntax check, a browser playback check, and a human review are distinct checks.

An AI tool's output can include material from other works. Check recognizable or unusually specific passages, code, and musical material, and resolve the source and rights before reuse. Public availability, attribution, or a generator's terms alone cannot establish third-party clearance. In the United States, copyright can protect human-authored contributions such as original revisions or creative selection and arrangement. Material generated entirely by AI lacks human authorship under the U.S. Copyright Office's analysis. Our licenses cover whatever rights the contributors can grant. [U.S. Copyright Office report on AI and copyrightability](https://www.copyright.gov/ai/Copyright-and-Artificial-Intelligence-Part-2-Copyrightability-Report.pdf).

## Contributions and external material

- Start with original text and code. Opcode syntax, signal-processing concepts, and other technical facts can inform an independently written explanation and patch. Link to references used. The Canonical Csound Manual publishes under the GNU Free Documentation License, so check its notice and the specific file before reusing any text, example, or image. [Csound Manual copyright notice](https://csound.com/manual/intro/copyright-notice/).
- Submit material you have permission to share under the applicable project license. For a contribution that incorporates third-party material, identify the affected files and record its creator, source URL and version, license or permission, modifications, and any notices to carry. Confirm that the proposed use fits its terms before including it. Use an independent replacement or a reference link when the terms are unclear or incompatible.
- For sound files, music, images, and other assets, verify rights in the shipped file and in any underlying composition, performance, or sample. Keep license notices beside the asset or in the page credits, where a reader can find them.

## Recipe syntax highlighting

The Astro build uses the MIT-licensed CodeMirror Csound language package and Lezer to highlight the original `.csd` text. Visitors receive styled HTML with the recipe. The build dependencies and their notices are available in their npm packages. [CodeMirror Csound](https://github.com/kunstmusik/codemirror-lang-csound) · [Lezer highlighting](https://www.npmjs.com/package/@lezer/highlight)

## Csound runtime

The playback code requests the published `@csound/browser` 7.0.0 module directly from jsDelivr. The Cookbook's static build contains the player integration, and the browser receives the Csound runtime from that third-party URL. The wrapper's npm package declares Apache-2.0. Its JavaScript bundle embeds a compressed build of the Csound engine from `@csound/wasm-bin` 7.0.0. The Wasm package declares LGPL v2.1 and upstream Csound identifies the core as LGPL v2.1 or later. [Pinned browser bundle](https://cdn.jsdelivr.net/npm/@csound/browser@7.0.0/dist/csound.js) · [Browser package manifest](https://registry.npmjs.org/@csound%2fbrowser/7.0.0) · [Wasm package manifest](https://registry.npmjs.org/@csound%2fwasm-bin/7.0.0) · [Core license notice](https://csound.com/manual/intro/copyright-notice/).

The exact npm release source revisions are [`30738b4`](https://github.com/csound/csound/tree/30738b4af31114b3a57c161335b65f1911300853/platform/wasm-wasi/browser) for the wrapper and [`67fc464`](https://github.com/csound/csound/tree/67fc4649e57396bebae029249e789911b6483981/platform/wasm-wasi) for `wasm-bin`. See the [upstream Wasm build guide](https://raw.githubusercontent.com/csound/csound/30738b4af31114b3a57c161335b65f1911300853/platform/wasm-wasi/README.md) and [wrapper third-party notices](https://raw.githubusercontent.com/csound/csound/30738b4af31114b3a57c161335b65f1911300853/platform/wasm-wasi/browser/THIRD_PARTY.md).

If a future release bundles, mirrors, or otherwise serves the runtime itself, check redistribution before publishing. A bundled JavaScript file can contain the LGPL engine even without a separate `.wasm` file. Preserve upstream license and copyright notices, including those for embedded dependencies. Follow Apache-2.0 §4 for the wrapper and verify the applicable LGPL §§4–6 terms for the binary and any combined work. Plan to provide equivalent access to the exact complete corresponding source, including the build scripts and any local changes, and address replacement or relinking where applicable. A generic link to a project homepage does not establish those requirements are met. [Apache-2.0](https://www.apache.org/licenses/LICENSE-2.0) · [LGPL v2.1](https://spdx.org/licenses/LGPL-2.1-or-later.html).
