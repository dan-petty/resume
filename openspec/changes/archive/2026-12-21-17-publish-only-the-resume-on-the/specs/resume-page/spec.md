# Spec Delta

## ADDED Requirements

### Requirement: The site publishes only the resume

The file `.devops/project.toml` SHALL name `AGENTS.md`, `CHANGELOG.md` and `CONTRIBUTING.md` in the key `docs.unpublished`, so that the Pages site is one page, the resume.

#### Scenario: The site is one page

- **WHEN** `devops docs site build --renderer vue --strict --output <dir>` runs
- **THEN** `index.html` is the only HTML file of `<dir>`, `search-index.json` holds one entry, and `index.html` holds no link to `AGENTS/`, `CHANGELOG/` or `CONTRIBUTING/`
