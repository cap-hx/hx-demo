# hx-demo

A demo marketing site for **HX Studio**, a fictional design and research studio for federal and civic teams. It is the starting point for a design-to-code workflow demo (code to Figma, design changes, and back to a live site).

Built with [Astro](https://astro.build) and [Tailwind CSS](https://tailwindcss.com). Based on the MIT-licensed [astro-landing-page](https://github.com/ttntm/astro-landing-page) template.

## Run locally

```
nvm use
npm install
npm run dev     # http://localhost:4321
```

## Edit content

- Page sections: `src/content/sections/*.md` (ordered by the `order` field)
- Capabilities and work cards: `src/data/*.json`
- Theme colors and fonts: `tailwind.config.cjs`

## Deploy to GitHub Pages

```
npm run build-ghp   # builds into /docs
```

Then commit `docs/` and serve it from Settings, Pages, branch `main`, folder `/docs`.
