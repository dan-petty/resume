# Tasks

## 1. Call the shared lint

Kind: CI. Changes: `.github/workflows/lint.yml`.

- [x] 1.1 The workflow calls `lint.yml` at the commit of the newest release, with `contents: read` only
  - Verification: `$ actionlint`
  - Verification: `$ zizmor --offline .github/`
- [x] 1.2 The files of the repository pass the linters
  - Verification: `$ git ls-files -z '*.sh' | xargs -0 -r shellcheck`
  - Verification: `$ renovate-config-validator --strict`

## 2. Document the file

Kind: documents. Changes: `CONTRIBUTING.md`.

- [x] 2.1 The table of files in `CONTRIBUTING.md` names the workflow
  - Verification: `$ grep -n 'lint.yml' CONTRIBUTING.md`

## Workflow follow-up

- An agent adds the check `Workflows / Lint` to the required checks of `main` after the merge, also in the answer `required_checks` of `.copier-answers.yml`, and comments the result on #59.
