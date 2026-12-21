# Proposal: #17

## Why
The Pages site of this repository is the resume for a reader outside the project. It also publishes `AGENTS.md`, `CHANGELOG.md` and `CONTRIBUTING.md` as pages, and its navigation lists them next to the resume (#17). devops-cli 0.406.0 holds the key `docs.unpublished` of the project profile, which keeps a root document out of the site (dan-petty/devops-cli#10930).

## What Changes
- `.devops/project.toml`: the table `[docs]` with `unpublished = ["AGENTS.md", "CHANGELOG.md", "CONTRIBUTING.md"]`.
- `CONTRIBUTING.md`: one sentence that the site is one page.

## Capabilities
- Modified: `resume-page`.

## Impact
The site is one page, the resume. With the page frame of dan-petty/devops-cli#10937, which devops-cli holds at `main` from `3938017a4` on, a site with one page has no sidebar and no search field. The three documents stay in the repository, and GitHub shows them there. The old addresses `/AGENTS/`, `/CHANGELOG/` and `/CONTRIBUTING/` of the site give 404; no page of the site and no document of the repository links to them. The change fits one pull request.

## Feasibility
- `devops docs site build --renderer vue --strict --output <dir>` with devops-cli at `b179d0541` and the key set: "Built 1 pages", `index.html` is the only HTML file of `<dir>`, `search-index.json` holds 1 entry, and `index.html` holds 0 links to `AGENTS/`, `CHANGELOG/` or `CONTRIBUTING/`.
- The workflow `Pages` runs devops-cli at `main`, so the next run after the merge uses the key.

## Existing Tool Considered
The key `docs.unpublished` of devops-cli is the tool. This change only sets it.
