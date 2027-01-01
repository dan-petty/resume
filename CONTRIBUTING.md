# Build and change the resume

This repository holds the resume of Daniel Petty as versioned source. One YAML file holds the content. [RenderCV](https://docs.rendercv.com) builds the PDF and the Markdown page from it.

Read the resume:

- [The page](https://dan-petty.github.io/resume/) of the latest commit. It is the home page of the site and the `README.md` of the repository.
- [The PDF](https://github.com/dan-petty/resume/releases/latest/download/daniel-petty-resume.pdf) of the latest release.

## Files

| File | Holds |
| :--- | :--- |
| `resume.yaml` | The content, the design and the build settings. Edit this file to change the resume. |
| `README.md` | The Markdown page that RenderCV writes. Do not edit it by hand. |
| `markdown/Header.j2.md` | The template of the head of `README.md`: the title, the link to the PDF and the contact lines. |
| `build/` | The PDF and the Typst source that RenderCV writes. Git does not hold this folder. |
| `Makefile` | The build commands and the RenderCV version. |
| `.devcontainer/devcontainer.json` | The dev container. Its image has `uv`, `make`, `gitleaks` and `pre-commit`, so the build and the hooks work in it with no more installs. |
| `.github/workflows/publish.yml` | The job that builds the PDF of a release and attaches it. |
| `.github/workflows/lint.yml` | The check of the workflows, the shell scripts and the Renovate config, from dan-petty/github-workflows. |
| `.github/scripts/profile-sync-issue.sh` | The script that opens the issue "Sync LinkedIn and Dice to <tag>" for a release that changes the text of the resume. |

RenderCV reads a template from a folder `markdown/` next to `resume.yaml` before its own template of the same name. Thus `markdown/Header.j2.md` replaces only the head of the page, and the sections come from the templates of RenderCV.

## Build

The build uses the `rendercv` command of `PATH`, which the image of the CI jobs holds. On a host with no such command, the build needs [uv](https://docs.astral.sh/uv/) and runs the fixed version of RenderCV.

```bash
make resume   # write build/daniel-petty-resume.pdf and README.md
make check    # fail when README.md is not the output of resume.yaml; it builds no PDF
```

## Change the resume

1. Edit `resume.yaml`.
2. Run `make resume` and read the PDF. It has 2 pages, and no job is split between them. If a change makes it longer, shorten the older jobs first.
3. Commit `resume.yaml` and `README.md` together. A pre-commit hook runs `make check` on a change of `resume.yaml`, `README.md`, `Makefile` or a template in `markdown/`. When it fails, it leaves the correct `README.md` in the work tree: add that file to the commit. The check Pre-commit runs the same hook on each pull request.

After the merge to `main`, the workflow `Pages` publishes `README.md` as the home page of the site. The site is that one page: the key `docs.unpublished` of `.devops/project.toml` keeps `AGENTS.md`, `CHANGELOG.md` and this file out of it. The input `site-title` of `.github/workflows/pages.yml` gives the name of the site. The file `zensical.toml` gives the description and the address that a search engine and a link preview show. The workflow does not start on a change of that file alone: start it with `devops gh workflow run pages.yml`.

## Release

Each version of the resume is a release with a tag and a PDF.

1. After a merge to `main` with a `feat` or `fix` change, release-please opens a release pull request. It holds the next version and the change log.
2. GitHub merges that pull request when its checks pass (auto-merge), with no step of a person. The merge creates a draft release with its tag.
3. The job `PDF` of `.github/workflows/publish.yml` builds `daniel-petty-resume.pdf` from the commit of the tag, attaches it to the draft and publishes the release.

A published release takes no more files, so the release stays a draft until the PDF is attached.

## Sync the profiles

The LinkedIn profile and the Dice profile hold text of the resume, and they do not follow a release by themselves. LinkedIn gives its [Profile Edit API](https://learn.microsoft.com/en-us/linkedin/shared/integrations/people/profile-edit-api) only to approved partners, and Dice has no public API for a candidate profile. So the owner changes both profiles by hand.

After the job `PDF`, the job `Profile sync issue` of `.github/workflows/publish.yml` compares `README.md` of the release with `README.md` of the release before it. When they differ, it opens the issue "Sync LinkedIn and Dice to <tag>" with the owner as assignee:

- The issue shows the changed text as a diff, and the LinkedIn field that each part of the resume feeds.
- It has a checklist for each site and the link to the PDF of the release.
- It has the label `owner/human`, so no roadmap job takes it.

A release that does not change `README.md` opens no issue, and a second run for the same tag opens no second issue. Close the issue when both profiles agree with the release.

A failure of the job fails the run of the workflow `Release`. A second run of the failed job is safe, because it opens no second issue.

To read the issue text of a release with no write to GitHub, run the script with `DRY_RUN=1`:

```bash
DRY_RUN=1 GITHUB_REPOSITORY=dan-petty/resume TAG=v0.5.0 SHA="$(git rev-parse v0.5.0)" .github/scripts/profile-sync-issue.sh
```

## Design

The colors of the PDF are the light values of the [devops-cli design tokens](https://github.com/dan-petty/devops-cli/blob/main/docs/DESIGN.md): `color.fg` for the text, `color.accent` for the name, the section titles and the links, and `color.fg-muted` for the footer. The font is Source Sans 3.
