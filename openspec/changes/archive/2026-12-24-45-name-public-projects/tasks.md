# Tasks

## 1. The text and the design of the resume (data)

Kind: data. Reads: `README.md` of dan-petty/devops-cli, dan-petty/infra, dan-petty/github-workflows and dan-petty/technoscaper.
Changes: `resume.yaml`, `README.md`.

- [x] 1.1 Write the summary, the skills list, the section `Public projects`, the bullets and the section `Certifications`.
  - Verification: `$ grep -c 'Certified Kubernetes Administrator (2023 – 2026)' README.md`
- [x] 1.2 Set the spaces so that the PDF has 2 pages and splits no job, and look at both pages.
  - Verification: `$ make resume`

## 2. The head of the page and the site name (configuration)

Kind: configuration. Reads: `pages.yml` of dan-petty/github-workflows v0.23.0.
Changes: `markdown/Header.j2.md`, `.github/workflows/pages.yml`, `CONTRIBUTING.md`, `README.md`.

- [x] 2.1 Put the link to the PDF first, and write `README.md` again from the source.
  - Verification: `$ sed -n 3p README.md`
- [x] 2.2 Set the input `site-title`.
  - Verification: `$ actionlint .github/workflows/pages.yml`

## 3. The table of the sync issue (configuration)

Kind: configuration. Changes: `.github/scripts/profile-sync-issue.sh`.

- [x] 3.1 Give the new section names in the table.
  - Verification: `$ DRY_RUN=1 GITHUB_REPOSITORY=dan-petty/resume TAG=v0.5.0 SHA=$(git rev-parse v0.5.0) .github/scripts/profile-sync-issue.sh | grep 'Public projects'`

## Workflow follow-up

- An agent reads `https://dan-petty.github.io/resume/` and the PDF of the release after the merge, and comments the result on #45.
- Pending a person: the merge of the pull request, because only a person merges a pull request outside homelab.
