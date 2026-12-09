import { defineConfig } from 'astro/config'
import tailwind from '@astrojs/tailwind'

const build = {
  baseURL: '/',
  outDir: './dist',
  siteURL: 'http://localhost:4321/'
}

const env = process.env.NODE_ENV

switch (env) {
  case 'pages':
    // GitHub Pages: https://cap-hx.github.io/hx-demo/
    build.baseURL = '/hx-demo/'
    build.outDir = './docs'
    build.siteURL = 'https://cap-hx.github.io/hx-demo/'
    break

  case 'production':
    build.siteURL = 'https://example.com/'
    break

  default:
    break
}

// https://astro.build/config
export default defineConfig({
  site: build.siteURL,
  base: build.baseURL,
  outDir: build.outDir,
  integrations: [
    tailwind({
      applyBaseStyles: false
    })
  ]
})
