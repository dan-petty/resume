# Design: #52

The change of #45 rejected a `zensical.toml` for the site name, because the input `site-title` does that with one line. The Pages workflow has no input for a description, and the builder reads it from this file only. The input stays the source of the title.

## Rejected alternatives

- **A path entry `zensical.toml` in `.github/workflows/pages.yml`.** Rejected: that file comes from the Copier template, so a local edit conflicts with the next update. A manual start of the workflow publishes a change of the file.
- **The availability in the description.** Rejected: the text goes out of date with no change of the resume.
