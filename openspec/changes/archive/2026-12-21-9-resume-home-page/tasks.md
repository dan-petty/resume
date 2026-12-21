# Tasks

## 1. Write the resume to the README

Kind: documents. Changes: `resume.yaml`, `markdown/Header.j2.md`, `README.md`, `CONTRIBUTING.md`, `docs/resume.md`, `Makefile`.

- [x] 1.1 Move the build instructions from `README.md` to `CONTRIBUTING.md`.
  - Verification: `$ grep -c '^# Build and change the resume' CONTRIBUTING.md`
- [x] 1.2 Set `markdown_path: README.md` in `resume.yaml` and delete `docs/resume.md`.
  - Verification: `$ test ! -e docs/resume.md`
- [x] 1.3 Add `markdown/Header.j2.md` with the title, the headline and the link to the PDF.
  - Verification: `$ grep -c '^# Resume of Daniel Petty$' README.md`
- [x] 1.4 Let `make check` compare `README.md` with the output of `resume.yaml`.
  - Verification: `$ make check`

## 2. Describe the files

Kind: documents. Changes: `CONTRIBUTING.md`.

- [x] 2.1 Give the new paths in the sections "Files", "Build" and "Change the resume", and name the template of the head.
  - Verification: `$ grep -c 'markdown/Header.j2.md' CONTRIBUTING.md`

## Workflow follow-up

- The page of agent instructions in the navigation of the site: dan-petty/devops-cli#10930.
- The check that `README.md` is the output of `resume.yaml` in the job Pre-commit: #11.
- A second agent in a separate session compares the site after the merge with the acceptance criteria of #9 in one comment.
- Pending a person: the merge of the pull request, because only a person merges a pull request outside homelab.
