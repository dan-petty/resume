# resume

The resume of Daniel Petty, kept as versioned source. One YAML file holds the content. [RenderCV](https://docs.rendercv.com) builds the PDF and the Markdown page from it.

Read it:

- [The page](https://dan-petty.github.io/resume/docs/resume/) of the latest commit.
- [The PDF](https://github.com/dan-petty/resume/releases/latest/download/daniel-petty-resume.pdf) of the latest release.

## Files

| File | Holds |
| :--- | :--- |
| `resume.yaml` | The content, the design and the build settings. Edit only this file. |
| `docs/resume.md` | The Markdown page that RenderCV writes. Do not edit it by hand. |
| `build/` | The PDF and the Typst source that RenderCV writes. Git does not hold this folder. |
| `Makefile` | The build commands and the RenderCV version. |
| `.github/workflows/publish.yml` | The job that builds the PDF of a release and attaches it. |

## Build

The build uses the `rendercv` command of `PATH`, which the devtools image holds. On a host with no such command, the build needs [uv](https://docs.astral.sh/uv/) and runs the fixed version of RenderCV.

```bash
make resume   # write build/daniel-petty-resume.pdf and docs/resume.md
make check    # fail when docs/resume.md is not the output of resume.yaml
```

## Change the resume

1. Edit `resume.yaml`.
2. Run `make resume` and read the PDF.
3. Commit `resume.yaml` and `docs/resume.md` together.

## Release

Each version of the resume is a release with a tag and a PDF.

1. After a merge to `main` with a `feat` or `fix` change, release-please opens a release pull request. It holds the next version and the change log.
2. GitHub merges that pull request when its checks pass (auto-merge). The label `hold-release` on the pull request holds the release. The merge creates a draft release with its tag.
3. The job `PDF` of `.github/workflows/publish.yml` builds `daniel-petty-resume.pdf` from the commit of the tag, attaches it to the draft and publishes the release.

A published release takes no more files, so the release stays a draft until the PDF is attached.

## Design

The colors of the PDF are the light values of the [devops-cli design tokens](https://github.com/dan-petty/devops-cli/blob/main/docs/DESIGN.md): `color.fg` for the text, `color.accent` for the name, the section titles and the links, and `color.fg-muted` for the footer. The font is Source Sans 3.
