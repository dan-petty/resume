# Proposal: #45

## Why
A reader who gets only the PDF sees no public project of the owner, and the summary and the skills list are older than the experience below them (#45). One expired certification has no date, so it can read as valid.

## What Changes
- `resume.yaml`: a section `Public projects`, a summary with facts, a skills list that agrees with the experience and the public repositories, verb sentences for MJ Freeway, AppliedTrust and Hawaiian Airlines, the name "CDS Global", the location "Remote" for the Georgia Department of Transportation, Sony and MJ Freeway, and one section `Certifications` with the years of each earlier entry.
- `resume.yaml`, key `design`: smaller spaces and a narrower date column, so that the PDF stays at 2 pages.
- `markdown/Header.j2.md`: the link to the PDF is the first line below the heading.
- `.github/workflows/pages.yml`: the site name is "Dan Petty".
- `.github/scripts/profile-sync-issue.sh`: the table of the LinkedIn fields has the new section names.
- `README.md`: the output of `make resume`.

## Capabilities
- Modified: `resume-page`, `profile-sync`.

## Impact
The page, the PDF and the site name change. The heading, the contact data, the dates and the jobs stay as they are. The next release holds the new PDF and opens the sync issue for LinkedIn and Dice. The change fits one pull request.

## Feasibility
- `make resume` with RenderCV 2.8 writes a PDF of 2 pages. Page 1 ends after the entry of Sony Corporation of America, and page 2 starts with the entry of Contino.
- The reusable workflow `pages.yml` of dan-petty/github-workflows v0.23.0 has the input `site-title` and gives it to `devops docs site build --site-title`.
- `devops docs site build --renderer vue --strict --site-title "Dan Petty"` with devops-cli 0.422.5 builds one page with the brand "Dan Petty".
- The same command writes no meta description and no Open Graph tag, so a description for link previews needs a change of devops-cli and is not in this change.

## Existing Tool Considered
RenderCV gives the section type, the design keys and the template folder, and the shared Pages workflow gives the input for the site name. This change adds no tool and deletes no code.
