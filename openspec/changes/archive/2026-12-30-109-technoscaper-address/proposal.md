# Proposal

## Why

The resume names the old address of Technoscaper (#109). The site is at `https://technoscaper.danielpetty.com/`, and a printed or copied resume shows the old name.

## What Changes

- `resume.yaml` and the built `README.md` link `https://technoscaper.danielpetty.com/`.
- The scenario of the requirement "The resume names the public projects" names the same address.

The change fits one pull request. It deletes no internal code.

## Impact

- `resume.yaml`, `README.md`, `openspec/specs/resume-page/spec.md`

## Feasibility

On 2026-12-30, `curl` gives status 200 for `https://technoscaper.danielpetty.com/`, and status 301 with that target for `https://dan-petty.github.io/technoscaper/`.

## Existing Tool Considered

RenderCV 2.8 builds `README.md` from `resume.yaml`. The change needs no other tool.
