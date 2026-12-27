# Proposal

## Why

The files of the repository template are at v0.25.0, and the newest release is v0.28.1 (#81). From Monday, 28 December, Renovate can open this update. On a copy, `copier update` leaves conflict markers in `.github/workflows/pages.yml`, because Renovate had moved the pin of that file by itself. GitHub cannot read such a file, so the site gets no new version. Renovate turns on the automatic merge when it opens an update, also when the update has a conflict (dan-petty/infra#582), and `main` requires only the title check. So this update would merge by itself.

## What Changes

- `copier update` to v0.28.1. The callers of the shared workflows get the commit of that release. `.copier-answers.yml` loses the answers `code_coverage` and `required_checks`, which the template does not ask any more.
- `.github/workflows/pages.yml` takes the pin of the template and keeps the line `site-title`.
- `github/repository.yaml` goes. No code reads it, and the settings of this repository are in OpenTofu (dan-petty/github-workflows#345).

Only the CI changes, so no spec changes. The change fits one pull request.

## Impact

- `.copier-answers.yml`, `github/repository.yaml`, and `labels.yml`, `pages.yml`, `pr-title.yml`, `pre-commit.yml`, `private-data.yml` and `release.yml` in `.github/workflows/`
- Renovate has no template update left to open here. The next one has no conflict in `pages.yml`, because since dan-petty/github-workflows#346 only the template moves that pin.

## Feasibility

Copier 9.19.2 made the update on a copy of `main`. Older versions fail here, because this repository has SHA-256 objects (dan-petty/github-workflows#345). Each input and secret that the callers pass exists in the shared workflows of v0.28.1.

## Existing Tool Considered

Copier makes the update. The change adds no tool, and it deletes 64 lines of settings.
