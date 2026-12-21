# release-pdf Specification

## Purpose

The PDF of the resume that each release of this repository holds, so that a reader can download
the document of one version, built from the commit of its tag.

## Requirements

### Requirement: A release holds the PDF of its commit

The workflow `.github/workflows/publish.yml` SHALL build `daniel-petty-resume.pdf` from the commit
of the release tag, attach it to the draft release and then publish the release.

#### Scenario: The publish workflow is valid

- **WHEN** `actionlint .github/workflows/publish.yml .github/workflows/release.yml` runs
- **THEN** it exits 0 and prints no finding

#### Scenario: A new release holds the PDF

- **WHEN** a release pull request merges and the run of the workflow `Release` ends
- **THEN** `gh release view <tag> --json isDraft,assets` shows `isDraft: false` and one file
  `daniel-petty-resume.pdf`

### Requirement: A published release stays unchanged

The workflow SHALL attach no file to a release that is published already. For such a release it
SHALL pass when the release holds `daniel-petty-resume.pdf`, and SHALL fail when the release holds
no such file.

#### Scenario: A second run for a published tag with the PDF

- **WHEN** the step `upload` runs for a tag whose release is published and holds the PDF
- **THEN** the log holds the notice "is published already: no file attached", the step calls no
  upload and exits 0

#### Scenario: A published release with no PDF

- **WHEN** the step `upload` runs for a tag whose release is published and holds no PDF
- **THEN** the step calls no upload and exits 1
