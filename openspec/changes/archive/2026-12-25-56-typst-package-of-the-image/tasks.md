# Tasks

## 1. Build the PDF with the package of the image

Kind: CI. Changes: `.github/workflows/publish.yml`.

- [x] 1.1 The image pin names the version that holds the package, and the step sets the folder
  - Verification: `$ grep -c 'XDG_CACHE_HOME: /usr/local/share/rendercv-cache' .github/workflows/publish.yml`
  - Verification: `$ actionlint`
- [x] 1.2 The build writes the PDF with no network and an empty `HOME`
  - Verification: `$ podman run --rm --network none -e HOME=/tmp/home -e XDG_CACHE_HOME=/usr/local/share/rendercv-cache -v "$PWD:/work" -w /work <image> make resume`
