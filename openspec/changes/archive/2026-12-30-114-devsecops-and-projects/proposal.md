# Proposal

## Why

The headline reads "Cloud DevOps", the security work has no line in the technical proficiencies, and the public projects list features without figures (#114).

## What Changes

- The headline and the first words of the summary name a cloud and DevSecOps engineer.
- The technical proficiencies have a line "Security".
- The entries of devops-cli, infra and github-workflows say what each one does, with figures from the repositories. Each project has its own entry.
- The scenarios that name the heading of the page have the new headline.
- The spacing of the lines, the jobs and the section titles in the PDF is a little smaller. The margins and the font sizes stay as they are.

The change fits one pull request. It deletes no internal code.

## Impact

- `resume.yaml`, `README.md`, `openspec/specs/resume-page/spec.md`

## Feasibility

- The section `Experience` supports each skill of the new line: attribute-based access control with IAM (Sony), AWS WAF and PCI standards (CDS Global), and hardened firewalls (AppliedTrust).
- On 2026-12-30, the tool catalog of devops-cli has 154 tools, `helm/` of dan-petty/infra has 32 folders, and the README of dan-petty/github-workflows lists 17 reusable workflows.
- Page 1 of the PDF of v0.7.0 has no free line, and the new text needs two more lines. With the old spacing the PDF has 3 pages. With the new spacing it has 2 pages, and page 2 starts with the first line of a job.

## Existing Tool Considered

RenderCV 2.8 builds `README.md` and the PDF from `resume.yaml`. The change needs no other tool.
