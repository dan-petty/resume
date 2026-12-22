# Proposal: #25

## Why
The LinkedIn profile and the Dice profile of the owner hold text of the resume. They do not follow a release, and nothing tells the owner that a release changed that text or which text changed (#25).

## What Changes
- `.github/scripts/profile-sync-issue.sh` (new): opens the issue "Sync LinkedIn and Dice to <tag>" when `README.md` differs between the release and the release before it.
- `.github/workflows/publish.yml`: the job `profile-sync` runs the script after the job `pdf`.
- `.copier-answers.yml` and `.github/workflows/release.yml`: the answer `release_publish_permissions` also gives `issues: write` to the publish workflow. `copier update --data` wrote both files, with the template at v0.22.14.
- `CONTRIBUTING.md`: the section "Sync the profiles".

## Capabilities
- Added: `profile-sync`.

## Impact
After a release that changes `README.md`, the owner gets one issue with the changed text, a checklist for each site and the link to the PDF. A release with an equal `README.md` opens no issue. The publish workflow gets the permission `issues: write`; the new job has `contents: read` and `issues: write`, and the job `pdf` does not change.

## Feasibility
- LinkedIn gives the Profile Edit API (scope `w_compliance`) only to approved partners: https://learn.microsoft.com/en-us/linkedin/shared/integrations/people/profile-edit-api, read 2026-12-22. I found no public Dice API for a candidate profile on that day.
- `DRY_RUN=1` runs of the script on this repository: for `v0.5.0` it prints the issue with the diff of the heading; for `v0.4.0` it prints "README.md is equal in v0.3.0 and v0.4.0"; for `v0.1.0` it prints "No release is before v0.1.0".
- The runner image holds `gh` and `git`, so the job installs nothing.
- The labels `owner/human` and `type/task` are in the repository.
- Not proved before the merge: the run in GitHub Actions. The publish workflow runs only in a run that creates a release.

## Existing Tool Considered
`git diff` gives the changed text and `gh issue create` opens the issue; the script only joins them. A LinkedIn or Dice automation tool is not an option: neither site has a public write API, and a browser bot is against the terms of LinkedIn.
