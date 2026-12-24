# Proposal: #52

## Why
The page of the resume has no description and no link preview, so a search result and a shared link show no summary (#52).

## What Changes
- `zensical.toml`: the description and the address of the site.
- `CONTRIBUTING.md`: where the text is, and how to publish a change of that file alone.

## Capabilities
- Modified: `resume-page`.

## Impact
Only the head of the page changes. The text of the resume, the PDF and the heading stay as they are. The change fits one pull request.

## Feasibility
- `devops docs site build --renderer vue --site-title "Dan Petty"` with devops-cli 0.423.0 reads `site_description` and `site_url` from `zensical.toml` and writes the tags.
- The same version gives the title "Dan Petty - Cloud DevOps", because a page title that starts with the site name keeps its form. The scenario of the site name still expects the older form, so this change corrects it.

## Existing Tool Considered
The site builder of devops-cli has the settings already. This change adds no tool and no code.
