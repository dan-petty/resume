# profile-sync Specification

## Purpose

The task of the owner after a release that changes the text of the resume: bring the LinkedIn
profile and the Dice profile to that release. Neither site gives a personal account an API that
writes a profile, so the repository says when the task is due and gives the changed text.

## Requirements

### Requirement: A release that changes the resume text opens one sync issue

The job `profile-sync` of `.github/workflows/publish.yml` SHALL run `.github/scripts/profile-sync-issue.sh`
after the job `pdf`. When `README.md` of the release commit differs from `README.md` of the release tag
before it, the script SHALL open one issue with the title "Sync LinkedIn and Dice to <tag>", the label
`owner/human` and the owner of the repository as assignee.

#### Scenario: The text changed

- **WHEN** `DRY_RUN=1 GITHUB_REPOSITORY=dan-petty/resume TAG=v0.5.0 SHA=$(git rev-parse v0.5.0) .github/scripts/profile-sync-issue.sh` runs
- **THEN** it prints the title `Sync LinkedIn and Dice to v0.5.0` and a body that holds the line `+# Dan Petty - Cloud DevOps`, a checklist for LinkedIn and for Dice, and the address of `daniel-petty-resume.pdf` of the release `v0.5.0`

#### Scenario: The text did not change

- **WHEN** the same command runs with `TAG=v0.4.0` and the commit of `v0.4.0`
- **THEN** it exits 0, prints a notice that `README.md` is equal in `v0.3.0` and `v0.4.0`, and prints no title

#### Scenario: The first release

- **WHEN** the same command runs with `TAG=v0.1.0` and the commit of `v0.1.0`
- **THEN** it exits 0 and prints a notice that no release is before `v0.1.0`

#### Scenario: The clone cannot answer

- **WHEN** the script runs with a `SHA` that the clone does not hold, or in a shallow clone
- **THEN** it exits 1 with an error and opens no issue

### Requirement: A second run opens no second issue

The script SHALL open no issue when an issue with the same title exists, open or closed.

#### Scenario: The issue is there already

- **WHEN** the script runs for a tag whose sync issue exists
- **THEN** it exits 0 with a notice and opens no issue

### Requirement: The sync issue names the field of each section

The table "Where the text goes" of the issue SHALL have a row for each section of `resume.yaml`.

#### Scenario: The sections of the resume

- **WHEN** `DRY_RUN=1 GITHUB_REPOSITORY=dan-petty/resume TAG=v0.5.0 SHA=$(git rev-parse v0.5.0) .github/scripts/profile-sync-issue.sh` runs
- **THEN** the table has the rows `Public projects` with the field `Projects` and `Certifications` with the field `Licenses & certifications`
