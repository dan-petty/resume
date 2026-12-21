# Design: #17

The key names each root document that the repository holds and that is not the resume. `README.md` is the home page and stays. `CLAUDE.md` and `GEMINI.md` are not root documents of the site, so the key does not name them.

## Rejected alternatives

- **A navigation file (`.nav.yml`) that lists only the resume.** Rejected: the file sets the navigation only. The build still writes a page and a search entry for each document.
- **Move the three documents out of the root.** Rejected: GitHub, release-please and the agents read them at the root.
