# Proposal

## Why

The step "Build the PDF" of `publish.yml` downloads the Typst package `fontawesome` from `packages.typst.org` at each release, with no pinned hash (#56). When that host does not answer, the release gets no PDF. The devtools image holds the package from version 1.18.0, but a render uses it only when `XDG_CACHE_HOME` names its folder.

## What Changes

- The step "Build the PDF" sets `XDG_CACHE_HOME: /usr/local/share/rendercv-cache`.
- `publish.yml` pins the devtools image 1.18.0, the first version that holds the package.

A release holds the same PDF as before, so no spec changes. The change fits one pull request.

## Impact

- `.github/workflows/publish.yml`
- The digest of the image now pins the package too. An update of RenderCV that needs another version of the package fails the build of the devtools image, not a release of this repository.

## Feasibility

- In a container of the image 1.18.0 with no network and an empty `HOME`, `make resume` with the variable writes `build/daniel-petty-resume.pdf`. Without the variable, it fails at the download of the package.

## Existing Tool Considered

RenderCV and the package folder of the devtools image cover the need. The change adds no tool.
