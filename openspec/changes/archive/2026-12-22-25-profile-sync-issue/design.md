# Design: #25

The issue is the sync sheet. It holds the changed text and the checklist, so the repository has no second generated page. The script compares `README.md`, not `resume.yaml`: `README.md` is the plain text that a reader sees, and it also changes when a template of `markdown/` changes.

The script finds the release before with `git describe` on the parent of the release commit. The release commit has its own tag (release-please creates the tag with the draft release), so `git describe` on the release commit gives that tag and not the release before. A commit that the clone does not hold, and a shallow clone, stop the script with an error: they must not look like a first release.

## Rejected alternatives

- **Write the profiles from a workflow.** Rejected: LinkedIn gives its Profile Edit API only to approved partners, and Dice has no public API for a candidate profile.
- **A workflow on the event `release: published`.** Rejected: the publish workflow publishes the release with the job token, and GitHub starts no workflow for an event of the job token.
- **A generated page with paste-ready text for each field.** Rejected: the page of the resume holds the full text already, and the diff in the issue holds the changed text. A second page would hold the same text again.
- **A reminder on a schedule.** Not in this change: the owner asked for the sync at a release. A 30-day reminder for Dice is a later item.
