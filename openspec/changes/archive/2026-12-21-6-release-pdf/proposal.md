# Proposal: #6

## Why
The owner wants a versioned resume. The release flow of the template gives each version a tag, but a release holds no PDF (#6): git does not hold `build/`, and no job builds the PDF. The release `v0.1.0` has 0 files. The repository has immutable releases, so a published release takes no more files.

## What Changes
- `.github/workflows/publish.yml` (new): the job `PDF` runs in the devtools image 1.17.0, checks out the commit of the tag, runs `make resume`, attaches `build/daniel-petty-resume.pdf` to the draft release and publishes the release.
- `.copier-answers.yml` and `.github/workflows/release.yml`: the template answer `release_publish_permissions: {contents: write}` renders the job `publish`, which calls that workflow in a run that creates a release.
- `release-please-config.json`: `draft` and `force-tag-creation`, so that release-please creates the tag and a draft release.
- `Makefile`: the build uses the `rendercv` command of `PATH`, and `uvx` with the fixed version on a host with no such command.
- `README.md`: the links to the page and to the PDF of the latest release, and the section "Release".

## Capabilities
- New: `release-pdf`.

## Impact
Each release from the next one holds `daniel-petty-resume.pdf`. A release is a draft for the time of the job `PDF`. When that job fails, the release stays a draft, and a new run of the failed job publishes it. The job downloads the Typst package `fontawesome` from `packages.typst.org` at the render (dan-petty/devtools#491). The change fits one pull request.

## Feasibility
- `devops gh api repos/dan-petty/resume/immutable-releases` gives `enabled: true`, and `devops gh api repos/dan-petty/resume/releases` gives `v0.1.0` with `immutable: true` and 0 files.
- The release workflow of dan-petty/github-workflows v0.22.14 gives the outputs `tag_name` and `sha`, and its template renders the job `publish` for an answer `release_publish_permissions` that is not empty (`copier update` of this change).
- dan-petty/devops-cli uses `draft` and `force-tag-creation` in its `release-please-config.json`, and its `publish.yml` publishes the draft with `gh release edit --draft=false`.
- `ghcr.io/dan-petty/devtools:1.17.0` holds RenderCV 2.8 (dan-petty/devtools#488). `make resume` in a container of that image with an empty home folder uses `/usr/local/bin/rendercv`, writes the PDF and writes a `docs/resume.md` equal to the file of git.
- `actionlint` and `zizmor --offline` report no finding for `publish.yml`.

## Existing Tool Considered
release-please and the job `publish` of the repository template make the release. RenderCV builds the PDF, and `gh release upload` attaches it. The change adds no program code and deletes none.
