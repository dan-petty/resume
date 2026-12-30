# Proposal

## Why

The headline reads "Cloud DevOps", the security work has no line in the technical proficiencies, and the public projects list features without figures (#114).

## What Changes

- The headline and the first words of the summary name a cloud and DevSecOps engineer.
- The technical proficiencies have a line "Security".
- The entries of devops-cli, infra and github-workflows say what each one does, with figures from the repositories. Each project has its own entry.
- The scenarios that name the heading of the page have the new headline.

The change fits one pull request. It deletes no internal code.

## Impact

- `resume.yaml`, `README.md`, `openspec/specs/resume-page/spec.md`

## Feasibility

- The section `Experience` supports each skill of the new line: attribute-based access control with IAM (Sony), AWS WAF and PCI standards (CDS Global), and hardened firewalls (AppliedTrust).
- On 2026-12-30, the tool catalog of devops-cli has 154 tools, `helm/` of dan-petty/infra has 32 folders, and the README of dan-petty/github-workflows lists 17 reusable workflows.
- Page 1 of the PDF of v0.7.0 has no free line. The new text needs about two more lines, so the PDF needs a check of its two pages.

## Existing Tool Considered

RenderCV 2.8 builds `README.md` and the PDF from `resume.yaml`. The change needs no other tool.
