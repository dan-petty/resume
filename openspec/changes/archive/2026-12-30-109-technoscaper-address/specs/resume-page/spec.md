# Spec Delta

## MODIFIED Requirements

### Requirement: The resume names the public projects

The resume SHALL have a section `Public projects` before the section `Experience`. Each entry SHALL link the public page or the repository of its project.

#### Scenario: The page links each project

- **WHEN** `sed -n '/^# Public projects/,/^# Experience/p' README.md` runs
- **THEN** the output links `github.com/dan-petty/devops-cli`, `github.com/dan-petty/infra`, `github.com/dan-petty/github-workflows` and `technoscaper.danielpetty.com`
