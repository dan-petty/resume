# Tasks

## 1. The sync issue of a release (workflow)

Kind: workflow. Reads: `.github/workflows/release.yml`, `README.md`, the tags.
Changes: `.github/scripts/profile-sync-issue.sh`, `.github/workflows/publish.yml`, `.copier-answers.yml`, `.github/workflows/release.yml`.

- [x] 1.1 Write the script and prove its three cases with `DRY_RUN=1`.
  - Verification: `$ DRY_RUN=1 GITHUB_REPOSITORY=dan-petty/resume TAG=v0.5.0 SHA="$(git rev-parse v0.5.0)" .github/scripts/profile-sync-issue.sh`
- [x] 1.2 Add the job `profile-sync` and give the publish workflow `issues: write` with `copier update --data`.
  - Verification: `$ actionlint .github/workflows/publish.yml .github/workflows/release.yml`

## 2. Documents

- [x] 2.1 Describe the task in `CONTRIBUTING.md`.
  - Verification: `$ grep -c '^## Sync the profiles' CONTRIBUTING.md`

## Workflow follow-up

- An agent reads the run of the job `Profile sync issue` at the next release and comments the result on #25: the issue for a release that changes `README.md`, or the notice for a release that does not.
- Pending a person: the merge of the pull request, because only a person merges a pull request outside homelab. The sync of the two profiles is always a task of the owner.
