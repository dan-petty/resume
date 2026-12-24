# Design: #45

Each term of the summary, the skills list and the projects comes from the experience in `resume.yaml` or from the README of a public repository. The design keys of RenderCV make the room for the new section, so no entry of a job goes away.

## Rejected alternatives

- **Delete the last two bullets of Global Capacity, and permit a page break inside a job.** Rejected: a render with smaller spaces and a narrower date column has 2 pages, keeps each bullet and splits no job.
- **The section title "Open source".** Rejected: dan-petty/github-workflows has no license file, so "Public projects" is the exact name.
- **Years for the Certified Kubernetes Administrator.** Rejected: no source of this repository holds them. The entry says "(expired)".
- **A `zensical.toml` for the site name.** Rejected: the input `site-title` of the Pages workflow does the same with one line.
