# Csound Cookbook

## Licensing and provenance

- Write original prose and runnable examples. Use documentation to verify facts and opcode behavior, and link to the relevant pages. Check the specific version and per-file terms before reusing any expression from a manual, music, repository, tutorial, or other source.
- Apply CC BY 4.0 to original prose, MIT-0 to original runnable recipe code, and MIT to original site software. Put `; SPDX-License-Identifier: MIT-0` inside `<CsInstruments>` in each original `.csd` file. Keep license information visible on recipe pages and bundled with distributable software.
- Apply project licenses only to rights the contributors can grant. Link to third-party material by default. For material incorporated with permission, document the author, exact source and version, applicable license, changes, and required notices. Preserve upstream terms and resolve compatibility before inclusion. Attribution alone cannot supply permission.
- Keep the public AI disclosure accurate. For each recipe, record which parts were AI-generated or AI-assisted and cite sources that informed the work. Report actual checks and human review separately. Verify generated claims against primary sources, check for recognizable copied expression, and leave out material with unresolved provenance. Avoid entering private or restricted source material into a generator.
- Keep the Csound runtime pinned. Recheck the actual files shipped to visitors and applicable license terms whenever the browser engine or its delivery changes. Read [licensing and provenance](docs/licensing.md) before adding outside material or redistributing Csound.

## Recipe changes

- Use the standalone `.csd` as the source for the player, displayed code, and download. Keep examples focused, self-contained, and reasonably quiet at their default settings.
- Check that the displayed recipe, downloadable file, and example behavior agree. Test the changed example with Csound and exercise browser playback when changing the player. Record the checks that ran and any remaining verification.

## Subagent strategy

- Delegate when it meaningfully improves quality, coverage, or parallel execution. Avoid overlapping investigations.
- Use medium reasoning for exploration, documentation, straightforward tests, and mechanical changes. Use high for implementation, review, and debugging. Use max for complex algorithms, architecture, and difficult bugs. Reserve ultra for exceptional problems.
- Have subagents return concise findings, changed files, verification results, and unresolved issues. The primary agent owns architectural coherence, integration, and final verification.
