/** @type {import('tailwindcss').Config} */
module.exports = {
  content: ['./src/**/*.{astro,html,js,jsx,md,mdx,svelte,ts,tsx,vue}'],
  theme: {
    extend: {
      colors: {
        ink: 'rgb(var(--c-ink) / <alpha-value>)',
        paper: 'rgb(var(--c-paper) / <alpha-value>)',
        'paper-dark': 'rgb(var(--c-paper-dark) / <alpha-value>)',
        signal: 'rgb(var(--c-signal) / <alpha-value>)',
        civic: 'rgb(var(--c-civic) / <alpha-value>)'
      },
      fontFamily: {
        display: ['var(--font-display)'],
        sans: ['var(--font-sans)']
      }
    }
  },
  plugins: [
    require('@tailwindcss/typography')
  ]
}
