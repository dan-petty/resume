# resume-page Specification

## Purpose

The Markdown page of the resume. The Pages site shows it as its home page, and GitHub shows it on
the front page of the repository. Thus a reader sees the resume with no click.

## Requirements

### Requirement: The README is the resume

The file `README.md` SHALL be the Markdown output that RenderCV writes from `resume.yaml`, and its
level-1 heading SHALL be the short name of the person, a hyphen with a space on each side, and the
headline of `resume.yaml`. The page SHALL hold no separate line for the headline.

#### Scenario: The README is the output of the source

- **WHEN** `make check` runs in a clean checkout
- **THEN** it exits 0 and `git diff --exit-code -- README.md` reports no difference

#### Scenario: The heading names the resume

- **WHEN** `head -n 1 README.md` runs
- **THEN** it prints `# Dan Petty - Cloud and DevSecOps engineer`

#### Scenario: The headline has no line of its own

- **WHEN** `grep -c '^Cloud and DevSecOps engineer$' README.md` runs
- **THEN** it prints `0`

#### Scenario: The site shows the resume first

- **WHEN** `devops docs site build --renderer vue --output <dir>` runs
- **THEN** `<dir>/index.html` holds the level-1 heading "Dan Petty - Cloud and DevSecOps engineer" and the position of
  the first entry of the section `Experience` of `resume.yaml`

### Requirement: The README links the PDF of the latest release

The first line below the level-1 heading of `README.md` SHALL link `daniel-petty-resume.pdf` of the latest release.

#### Scenario: The link is the first line of the head

- **WHEN** `sed -n 3p README.md` runs
- **THEN** it prints `- [Download the resume (PDF)](https://github.com/dan-petty/resume/releases/latest/download/daniel-petty-resume.pdf)`

#### Scenario: The link is in the head

- **WHEN** `grep -c 'releases/latest/download/daniel-petty-resume.pdf' README.md` runs
- **THEN** it prints `1`

### Requirement: The site publishes only the resume

The file `.devops/project.toml` SHALL name `AGENTS.md`, `CHANGELOG.md` and `CONTRIBUTING.md` in the key `docs.unpublished`, so that the Pages site is one page, the resume.

#### Scenario: The site is one page

- **WHEN** `devops docs site build --renderer vue --strict --output <dir>` runs
- **THEN** `index.html` is the only HTML file of `<dir>`, `search-index.json` holds one entry, and `index.html` holds no link to `AGENTS/`, `CHANGELOG/` or `CONTRIBUTING/`

### Requirement: The resume names the public projects

The resume SHALL have a section `Public projects` before the section `Experience`. Each entry SHALL link the public page or the repository of its project.

#### Scenario: The page links each project

- **WHEN** `sed -n '/^# Public projects/,/^# Experience/p' README.md` runs
- **THEN** the output links `github.com/dan-petty/devops-cli`, `github.com/dan-petty/infra`, `github.com/dan-petty/github-workflows` and `technoscaper.danielpetty.com`

### Requirement: An expired certification says so

Each certification that is not valid SHALL have its range of years or the word "expired" next to its name.

#### Scenario: The Kubernetes certification is expired

- **WHEN** `grep -c 'Certified Kubernetes Administrator (2023 – 2026)' README.md` runs
- **THEN** it prints `1`

### Requirement: The PDF has two pages

The PDF that `make resume` writes SHALL have 2 pages, and no job SHALL be split between them.

#### Scenario: The page count

- **WHEN** `make resume` runs and an agent or a person opens `build/daniel-petty-resume.pdf`
- **THEN** the footer of the last page ends with `2/2`, and page 2 starts with the first line of a job

### Requirement: The site has the name of the person

The site SHALL have the name "Dan Petty", which `.github/workflows/pages.yml` gives in the input `site-title`.

#### Scenario: The brand of the site

- **WHEN** `devops docs site build --renderer vue --strict --site-title "Dan Petty" --output <dir>` runs
- **THEN** the title element of `<dir>/index.html` is "Dan Petty - Cloud and DevSecOps engineer"

### Requirement: The page has a description and a link preview

The file `zensical.toml` SHALL hold the description, the address and the preview image of the site, and the page SHALL show them in its tags for search engines and link previews.

#### Scenario: The tags of the page

- **WHEN** `devops docs site build --renderer vue --strict --site-title "Dan Petty" --output <dir>` runs
- **THEN** `<dir>/index.html` holds the tags `description`, `og:title`, `og:description` and `og:url`, and `og:url` is `https://dan-petty.github.io/resume/`

#### Scenario: A link preview shows an image

- **WHEN** `devops docs site build --renderer vue` builds the site
- **THEN** `index.html` holds `og:image` with `https://danielpetty.com/og-image.png` and `twitter:card` with `summary_large_image`
