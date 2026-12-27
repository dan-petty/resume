# Tasks

## 1. Update the template

Kind: CI. Changes: the files of the template.

- [x] 1.1 `.copier-answers.yml` names v0.28.1, and no file holds a conflict marker
  - Verification: `$ grep -c '_commit: v0.28.1' .copier-answers.yml`
  - Verification: `$ ! git grep -nE '^(<<<<<<<|>>>>>>>)'`
- [x] 1.2 The workflows pass the linters
  - Verification: `$ actionlint`
  - Verification: `$ zizmor --offline .github/`
- [x] 1.3 No text names the deleted settings file
  - Verification: `$ ! git grep -n 'github/repository.yaml' -- . ':!openspec/changes' ':!CHANGELOG.md'`
