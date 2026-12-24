## ADDED Requirements

### Requirement: The sync issue names the field of each section

The table "Where the text goes" of the issue SHALL have a row for each section of `resume.yaml`.

#### Scenario: The sections of the resume

- **WHEN** `DRY_RUN=1 GITHUB_REPOSITORY=dan-petty/resume TAG=v0.5.0 SHA=$(git rev-parse v0.5.0) .github/scripts/profile-sync-issue.sh` runs
- **THEN** the table has the rows `Public projects` with the field `Projects` and `Certifications` with the field `Licenses & certifications`
