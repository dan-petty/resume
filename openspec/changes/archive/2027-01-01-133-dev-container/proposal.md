# Proposal: #133

## Why

The repository has no dev container. A person needs `uv`, `make`, `gitleaks` and `pre-commit` to build the resume and to
run the hooks, and finds the versions alone (#133).

## What Changes

- `.devcontainer/devcontainer.json` names the image `ghcr.io/dan-petty/devtools/base` at a tag and its digest. Renovate
  updates both. The file names no Feature, so it needs no lock file. The image names the user `vscode`.
- `CONTRIBUTING.md` lists the file.
- No spec delta: the resume and the release do not change.
- Fits in one pull request.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

None.

## Impact

- `.devcontainer/devcontainer.json` and `CONTRIBUTING.md`.

## Feasibility

Tested on 2027-01-01 on linux/amd64, in the dev container: `make check`, `make resume` and the pre-commit hooks pass. The
image has no `rendercv`, so `make` runs the pinned version with `uvx`.

## Existing Tool Considered

The image exists, and the `devcontainer` manager of Renovate reads the file. The change builds no tool and deletes no
internal code.
