# Proposal: #9

## Why
The Pages site of this repository is the public resume, but a visitor does not see the resume first (#9). The home page of the site is `README.md`, which tells how to build the repository, and the resume is one click away at `docs/resume/`. The title of the resume page is "Daniel Petty's CV", the default of RenderCV, and the owner calls the document a resume.

## What Changes
- `resume.yaml`: RenderCV writes the Markdown page to `README.md`, not to `docs/resume.md`. The site build and GitHub both show `README.md` first.
- `markdown/Header.j2.md` (new): the template of the head of the page. It gives the title "Resume of Daniel Petty", the headline and a link to the PDF of the latest release.
- `CONTRIBUTING.md`: the text of the old `README.md` (files, build, change, release, design), with the new paths.
- `docs/resume.md`: deleted. The folder `docs/` holds no other file.
- `Makefile`: `make check` compares `README.md` with the output of `resume.yaml`.

## Capabilities
- New: `resume-page`.

## Impact
The address `https://dan-petty.github.io/resume/` and the front page of the repository on GitHub show the resume. The address `https://dan-petty.github.io/resume/docs/resume/` goes away. The site dates from 2026-12-21, the repository setting `homepage` names the home page, and the profile README links the repository. The build instructions move to the page `CONTRIBUTING/` of the site. The navigation of the site keeps the page of agent instructions, which is dan-petty/devops-cli#10930. The change fits one pull request.

## Feasibility
- `devops docs site build --renderer vue` (devops-cli 0.405.0) builds the home page from `README.md` (`_md_to_url_key` in `src/devops_cli/docs/vue_pages.py`) and has no option for a different home page. A build in this change gives an `index.html` with the level-1 heading "Resume of Daniel Petty" and the first role of `resume.yaml`.
- RenderCV 2.8 looks for a template in the folder of the input file before its own folder (`renderer/templater/templater.py`, the `FileSystemLoader` list). `make resume` with `markdown/Header.j2.md` writes the new head and leaves each section as before.
- The workflow `Pages` starts on a push that changes `README.md` or `CONTRIBUTING.md` (`.github/workflows/pages.yml`, key `paths`).
- The same build publishes each root document that the repository holds, and `AGENTS.md` is one of them (`SITE_ROOT_DOCUMENTS`). A `.nav.yml` does not remove a page. Thus the criterion for the navigation moved to dan-petty/devops-cli#10930, as the issue text asks.

## Existing Tool Considered
RenderCV writes the page, and its template override gives the title. The site build of devops-cli and the shared Pages workflow of dan-petty/github-workflows publish it. The change adds no program code and no build step, and deletes none.
