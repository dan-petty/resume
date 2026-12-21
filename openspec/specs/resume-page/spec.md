# resume-page Specification

## Purpose

The Markdown page of the resume. The Pages site shows it as its home page, and GitHub shows it on
the front page of the repository. Thus a reader sees the resume with no click.

## Requirements

### Requirement: The README is the resume

The file `README.md` SHALL be the Markdown output that RenderCV writes from `resume.yaml`, and its
level-1 heading SHALL hold the word "Resume" and the name of the person.

#### Scenario: The README is the output of the source

- **WHEN** `make check` runs in a clean checkout
- **THEN** it exits 0 and `git diff --exit-code -- README.md` reports no difference

#### Scenario: The heading names the resume

- **WHEN** `head -n 1 README.md` runs
- **THEN** it prints `# Resume of Daniel Petty`

#### Scenario: The site shows the resume first

- **WHEN** `devops docs site build --renderer vue --output <dir>` runs
- **THEN** `<dir>/index.html` holds the level-1 heading "Resume of Daniel Petty" and the position of
  the first entry of the section `Experience` of `resume.yaml`

### Requirement: The README links the PDF of the latest release

The head of `README.md` SHALL link `daniel-petty-resume.pdf` of the latest release.

#### Scenario: The link is in the head

- **WHEN** `grep -c 'releases/latest/download/daniel-petty-resume.pdf' README.md` runs
- **THEN** it prints `1`

### Requirement: The site publishes only the resume

The file `.devops/project.toml` SHALL name `AGENTS.md`, `CHANGELOG.md` and `CONTRIBUTING.md` in the key `docs.unpublished`, so that the Pages site is one page, the resume.

#### Scenario: The site is one page

- **WHEN** `devops docs site build --renderer vue --strict --output <dir>` runs
- **THEN** `index.html` is the only HTML file of `<dir>`, `search-index.json` holds one entry, and `index.html` holds no link to `AGENTS/`, `CHANGELOG/` or `CONTRIBUTING/`
