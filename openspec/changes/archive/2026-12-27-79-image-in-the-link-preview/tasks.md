# Tasks

## 1. Show an image in the link preview

Kind: data. Changes: `zensical.toml`.

- [x] 1.1 The settings name the image
  - Verification: `$ devops docs site build --renderer vue --strict --output <dir> --site-title "Dan Petty"`, then `$ grep -c 'property="og:image" content="https://danielpetty.com/og-image.png"' <dir>/index.html` prints `1`

## After the merge

An agent starts the Pages workflow and reads `og:image` of the live page. A change of `zensical.toml` alone does not start that workflow.
