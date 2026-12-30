# Spec Delta

## MODIFIED Requirements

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

### Requirement: The site has the name of the person

The site SHALL have the name "Dan Petty", which `.github/workflows/pages.yml` gives in the input `site-title`.

#### Scenario: The brand of the site

- **WHEN** `devops docs site build --renderer vue --strict --site-title "Dan Petty" --output <dir>` runs
- **THEN** the title element of `<dir>/index.html` is "Dan Petty - Cloud and DevSecOps engineer"
