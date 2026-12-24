## MODIFIED Requirements

### Requirement: The site has the name of the person

The site SHALL have the name "Dan Petty", which `.github/workflows/pages.yml` gives in the input `site-title`.

#### Scenario: The brand of the site

- **WHEN** `devops docs site build --renderer vue --strict --site-title "Dan Petty" --output <dir>` runs
- **THEN** the title element of `<dir>/index.html` is "Dan Petty - Cloud DevOps"

## ADDED Requirements

### Requirement: The page has a description and a link preview

The file `zensical.toml` SHALL hold the description and the address of the site, and the page SHALL show them in its tags for search engines and link previews.

#### Scenario: The tags of the page

- **WHEN** `devops docs site build --renderer vue --strict --site-title "Dan Petty" --output <dir>` runs
- **THEN** `<dir>/index.html` holds the tags `description`, `og:title`, `og:description` and `og:url`, and `og:url` is `https://dan-petty.github.io/resume/`
