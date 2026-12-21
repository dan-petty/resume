# Tasks

## 1. Render the publish job of the template

Kind: workflows. Changes: `.copier-answers.yml`, `.github/workflows/release.yml`.

- [x] 1.1 Run `copier update --data 'release_publish_permissions={contents: write}' --defaults --trust`.
  - Verification: `$ grep -c 'publish.yml' .github/workflows/release.yml`

## 2. Build and attach the PDF

Kind: workflows. Changes: `.github/workflows/publish.yml`, `release-please-config.json`, `Makefile`.

- [x] 2.1 Add `.github/workflows/publish.yml` with the job `PDF`.
  - Verification: `$ actionlint .github/workflows/publish.yml .github/workflows/release.yml`
- [x] 2.2 Set `draft` and `force-tag-creation` in `release-please-config.json`.
  - Verification: `$ jq -e '.draft and ."force-tag-creation"' release-please-config.json`
- [x] 2.3 Let the `Makefile` use `rendercv` of `PATH`, with `uvx` as the fallback.
  - Verification: `$ make resume`

## 3. Document the release

Kind: documents. Changes: `README.md`.

- [x] 3.1 Link the page and the PDF of the latest release, and describe the release in a section "Release".
  - Verification: `$ grep -c 'releases/latest/download/daniel-petty-resume.pdf' README.md`

## Workflow follow-up

- The check that `docs/resume.md` is the output of `resume.yaml` in the job Pre-commit: #11.
- A second agent in a separate session compares the first release after the merge with the acceptance criteria of #6 in one comment.
