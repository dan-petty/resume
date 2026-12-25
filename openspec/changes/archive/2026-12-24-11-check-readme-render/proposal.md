# Proposal: #11

## Why
No job checks that `README.md` is the output of `resume.yaml`. A pull request that changes only `resume.yaml` passes each check, and the Pages site then shows an old resume (#11).

## What Changes
- `.pre-commit-config.yaml`: the local hook `readme-output` runs `make check` on a change of `resume.yaml`, `README.md`, `Makefile` or a template in `markdown/`.
- `Makefile`: the target `check` renders only the Markdown page, and fails when Git does not hold `README.md`.
- `.copier-answers.yml` and the workflows of the template: the version v0.25.0 of dan-petty/github-workflows, whose job Pre-commit runs in an image with RenderCV.
- `CONTRIBUTING.md`: what the hook does, and what to do when it fails.

The requirement "The README is the resume" of `resume-page` stays as it is. The change adds a check of it and changes no page and no PDF, so it has no spec delta. It fits one pull request.

## Capabilities
None.

## Impact
Each pull request gets the check, because the job Pre-commit runs each hook on all files. On a workstation, the hook runs only for a commit that changes one of its files. A host with no `rendercv` in `PATH` runs the fixed version with `uvx`, as `make resume` does.

## Feasibility
- `.github/workflows/pre-commit.yml` of dan-petty/github-workflows v0.25.0 pins `ghcr.io/dan-petty/devtools:1.17.1@sha256:4ac5bc4d…`. The job `PDF` of the release v0.6.0 ran in the image with that digest, and its log shows the command `rendercv render resume.yaml` from `PATH`, with no `uvx`.
- With RenderCV 2.8, no network and an empty cache, `rendercv render resume.yaml` fails at the download of the Typst package fontawesome. `rendercv render --dont-generate-typst resume.yaml` writes `README.md` with no network and no difference.
- The output does not depend on the day: a render with `--settings.current_date 2031-05-05` gives the same `README.md`.
- With the hooks of the older configuration, a changed headline in `resume.yaml` and an old `README.md` pass `pre-commit run --all-files`.

## Existing Tool Considered
pre-commit runs the hook, and RenderCV and `git diff` do the check through the target `check` of the `Makefile`. The change adds no tool and no code.
