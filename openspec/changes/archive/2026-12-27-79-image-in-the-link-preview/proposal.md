# Proposal

## Why

The page of the resume has no `og:image`. A shared link shows a small card with no picture (#79).

## What Changes

- `zensical.toml` sets `extra.og_image` to the preview image of https://danielpetty.com/. The site build of devops-cli writes `og:image` and the large card from it.

The change fits one pull request.

## Impact

- `zensical.toml`
- The image stays in the repository of danielpetty.com. A new image there also changes the preview of the resume.

## Existing Tool Considered

The setting `extra.og_image` of the site build covers the need. The change adds no tool and no file.
