# Tasks

## 1. The description and the address of the site (configuration)

Kind: configuration. Changes: `zensical.toml`, `CONTRIBUTING.md`.

- [x] 1.1 Write the settings, and tell in `CONTRIBUTING.md` how to publish them.
  - Verification: `$ devops docs site build --renderer vue --site-title "Dan Petty" --output build/site && grep -cE 'name="description"|og:(title|description|url)' build/site/index.html`

## Workflow follow-up

- An agent starts the workflow `Pages` after the merge, reads the tags of `https://dan-petty.github.io/resume/`, and comments the result on #52.
- Pending a person: the merge of the pull request, because only a person merges a pull request outside homelab.
