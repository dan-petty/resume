# Tasks

## 1. The key of the project profile (configuration)

Kind: configuration. Reads: `.devops/project.toml`, the docs site section of `docs/SDLC.md` of devops-cli.
Changes: `.devops/project.toml`, `CONTRIBUTING.md`.

- [x] 1.1 Set `docs.unpublished` to the three documents.
  - Verification: `$ devops docs site build --renderer vue --strict --output /tmp/site && find /tmp/site -name '*.html'`
- [x] 1.2 State in `CONTRIBUTING.md` that the site is one page.
  - Verification: `$ grep -c 'docs.unpublished' CONTRIBUTING.md`

## Workflow follow-up

- A second agent in a separate session compares `https://dan-petty.github.io/resume/` with the acceptance criteria of #17 in one comment, after the Pages run of the merge.
- Pending a person: the merge of the pull request, because only a person merges a pull request outside homelab.
