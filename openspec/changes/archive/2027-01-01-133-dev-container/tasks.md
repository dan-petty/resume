# Tasks

## 1. Add the dev container

Kind: configuration. Changes: `.devcontainer/devcontainer.json`, `CONTRIBUTING.md`.

- [x] 1.1 Name the image of the dev container.
  - Verification: `$ devcontainer read-configuration --workspace-folder .`
- [x] 1.2 List the file in `CONTRIBUTING.md`.
  - Verification: `$ grep -q '.devcontainer/devcontainer.json' CONTRIBUTING.md`
