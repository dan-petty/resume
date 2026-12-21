# Design: #6

One job does the build, the upload and the publication, in this order, so a published release always holds its PDF. The job checks out the input `sha`, because the commit of the tag can be older than the commit of the run. The image is fixed with its tag and digest, as each shared workflow of dan-petty/github-workflows fixes it, and Renovate updates both.

A second run for the same tag finds a published release, which takes no file. When that release holds the PDF, the step stops with a notice and exit 0. When it holds no PDF, or the step cannot read the release, the step fails, so a release with no PDF never gives a passed job.

## Rejected alternatives

- **Attach the PDF to a published release.** Rejected: `immutable-releases` is enabled for the repository, and the release `v0.1.0` shows `immutable: true`. Such a release takes no new file.
- **Hold the PDF in git.** Rejected: a binary file for each change makes the history large, and the file can differ from `resume.yaml`. A release gives each version one file.
- **`uvx rendercv` in the workflow.** Rejected: a workflow installs no package, and the devtools image holds RenderCV from 1.17.0 (owner rule of 2026-12-02).
- **A build attestation of the PDF (`actions/attest`).** Rejected for this item: it adds the permissions `id-token: write` and `attestations: write` to the job, and the issue does not ask for it.
- **A guard job as in dan-petty/devops-cli.** Rejected: that workflow has many jobs to skip. Here one step reads `isDraft` of the release.
