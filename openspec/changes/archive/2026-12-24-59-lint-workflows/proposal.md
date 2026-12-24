# Proposal

## Why

No check runs actionlint, shellcheck, zizmor or the validator of the Renovate config on this repository (#59). CodeQL scans the workflows, and the hooks check the syntax of the YAML and JSON files, but no linter reads the shell script. `publish.yml` has `contents: write` and publishes each release, and `profile-sync-issue.sh` runs in it. Six repositories call the lint of dan-petty/github-workflows for the same kind of files. The repository template renders no caller of it, so a new repository starts without one.

## What Changes

- `.github/workflows/lint.yml` calls the reusable workflow `lint.yml` of dan-petty/github-workflows: actionlint, shellcheck, zizmor and the validator of the Renovate config. The file is the one of dan-petty/dotfiles, with a comment that fits this repository and the pin of the newest release.
- `CONTRIBUTING.md` lists the file.

Only the CI changes, so no spec changes. The change fits one pull request.

## Impact

- `.github/workflows/lint.yml`, `CONTRIBUTING.md`
- Each pull request and each push to `main` runs one more job of about one minute, in the devtools image that the pinned release names.
- The check has the name `Workflows / Lint`. A ruleset can require it after the first run.

## Feasibility

- The linters give no finding on this repository today: actionlint 1.17.1, shellcheck 0.11.0, `zizmor --offline .github/` 1.33.1 and `renovate-config-validator --strict` 45.51.0. The shared lint takes the newest version of the validator, so a new release of Renovate can fail the job.
- On a copy with a wrong input name in the call of `publish.yml`, a shell error, a template injection and a wrong Renovate option, each one was found. The hooks of today passed that copy.
- A wrong input name of an action or a shared workflow that is pinned by commit was not found.
- The caller did not run on GitHub.

## Existing Tool Considered

The reusable workflow exists and runs four open linters. The change adds no tool and no settings file, and it deletes no internal code.
