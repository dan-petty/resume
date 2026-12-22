# Tasks

## 1. The heading of the page (configuration)

Kind: configuration. Reads: `resume.yaml`, the template `Header.j2.md` of RenderCV 2.8.
Changes: `markdown/Header.j2.md`, `README.md`.

- [x] 1.1 Write the heading `# Dan Petty - <headline>` in the template and remove the headline line.
  - Verification: `$ make resume && head -n 1 README.md`
- [x] 1.2 Write `README.md` again from the source.
  - Verification: `$ make check`

## Workflow follow-up

- An agent reads the heading of `https://dan-petty.github.io/resume/` after the Pages run of the merge and comments the result on #22.
- Pending a person: the merge of the pull request, because only a person merges a pull request outside homelab.
