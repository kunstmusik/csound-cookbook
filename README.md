# Csound Cookbook

Csound Cookbook teaches sound synthesis through short recipes. Each recipe plays in the browser and includes an explanation and a standalone `.csd` download for desktop Csound 7. Much of the initial prose, example code, and site implementation was generated with AI.

## Run locally

Use Node.js 22.23.4 or newer and npm.

```sh
npm ci
npm run dev
```

Open the URL printed by Astro. The first Play click needs an internet connection to fetch the Csound engine. Use `localhost` for local playback.

```sh
npm run check
npm run build
npm run preview
```

`npm run build` generates the static site in `dist/`. Serve that directory over HTTPS for browser audio on a public host. The current player works without cross-origin isolation headers.

## Deployment

Every push to `main` checks and builds the site before deploying it to [GitHub Pages](https://kunstmusik.github.io/csound-cookbook/). The [deployment workflow](.github/workflows/deploy-pages.yml) uses the URL and base path provided by GitHub Pages. The repository's Pages publishing source is **GitHub Actions**.

## Contribute a recipe

See [recipe authoring and coding practices](docs/coding-practices.md) for the Markdown format, the matching `.csd` file, and verification steps. [AGENTS.md](AGENTS.md) summarizes the provenance and licensing rules for contributors and coding agents.

## Licenses

- Original recipe prose and project documentation use [CC BY 4.0](LICENSES/CC-BY-4.0.txt).
- Original runnable examples use [MIT-0](LICENSES/MIT-0.txt). You can use them in your own projects without attribution.
- Original site software uses [MIT](LICENSE).

See [licensing and provenance](docs/licensing.md) for attribution, AI-generated material, and the Csound runtime's upstream licenses.
