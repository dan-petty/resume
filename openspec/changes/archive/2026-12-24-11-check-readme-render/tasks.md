# Tasks

## 1. The template version (configuration)

Kind: configuration. Reads: the template of dan-petty/github-workflows v0.25.0.
Changes: `.copier-answers.yml`, `.github/workflows/`.

- [x] 1.1 Run the update of the template, so that the job Pre-commit runs in an image with RenderCV.
  - Verification: `$ ! grep -rhE 'uses: dan-petty/github-workflows/' .github/workflows | grep -v '# v0.25.0$' && grep -qx '_commit: v0.25.0' .copier-answers.yml`

## 2. The check of the page (configuration)

Kind: configuration. Reads: `resume.yaml`, `markdown/`.
Changes: `Makefile`, `.pre-commit-config.yaml`, `CONTRIBUTING.md`.

- [x] 2.1 Render only the Markdown page in the target `check`.
  - Verification: `$ make check && make -n check | grep -q -- '--dont-generate-typst'`
- [x] 2.2 Add the hook, and tell in `CONTRIBUTING.md` what to do when it fails.
  - Verification: `$ pre-commit run readme-output --all-files`
- [x] 2.3 Show that the hook fails for a change of `resume.yaml` with an old `README.md`, in a scratch copy.
  - Verification: `$ d=$(mktemp -d) && git archive HEAD | tar x -C "$d" && cd "$d" && git init -q -b test && sed -i 's/^  headline: .*/  headline: Test/' resume.yaml && git add -A && ! pre-commit run readme-output --all-files`

## Workflow follow-up

- Pending a person: the merge of the pull request, because only a person merges a pull request outside homelab.
