<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://sidra-lang.github.io/assets/logo-dark.svg">
    <source media="(prefers-color-scheme: light)" srcset="https://sidra-lang.github.io/assets/logo.svg">
    <img alt="Sidra — Sideral Spark" src="https://sidra-lang.github.io/assets/logo.svg" width="56" height="56">
  </picture>
</p>

<h1 align="center">sidra-lang.github.io</h1>

<p align="center">
  Official website, documentation, performance tracker, and in-browser playground for the <a href="https://github.com/sidra-lang/sidra.sdr">Sidra programming language</a>.<br>
  Live at <a href="https://sidra-lang.github.io/"><strong>sidra-lang.github.io</strong></a>.
</p>

## Build Locally

The static site generator and interactive browser islands are written in pure Sidra.

```sh
# Clone sidra.sdr (docs & brand SVGs) next to or inside .sidra-src
sidra fetch && sidra check
(cd web && sidra fetch && sidra check)
(cd perfview && sidra fetch && sidra check)

sidra run --release -- \
  --site-root . \
  --repo-root .sidra-src \
  --out _site \
  --sidra "$(which sidra)" \
  --base-path "/" \
  --verify-links
```

Brand marks (`logo.svg`, `logo-dark.svg`, `icon.svg`, `hero-light.svg`, `hero-dark.svg`) are synced from [`sidra-lang/sidra.sdr/docs/assets`](https://github.com/sidra-lang/sidra.sdr/tree/main/docs/assets) during the GitHub Pages workflow.
