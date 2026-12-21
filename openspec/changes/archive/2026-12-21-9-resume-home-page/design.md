# Design: #9

The site build makes its home page from `README.md`, and GitHub shows the same file on the front page of the repository. Thus RenderCV writes its Markdown output to `README.md`, and one file serves both places. The build instructions move to `CONTRIBUTING.md`, the name that GitHub links for such text and that the site build publishes as a page.

RenderCV builds the page from one template for the head and one for each entry type. Only the head changes, so the repository holds only `markdown/Header.j2.md`. Each other template stays the template of RenderCV, and an update of RenderCV changes the sections with no edit here.

## Rejected alternatives

- **Keep `docs/resume.md` and make `README.md` a short page with a link.** Rejected: criterion 1 of #9 asks for the resume "with no click".
- **A copy step that writes `docs/resume.md` to `README.md`.** Rejected: the issue says "Add no build step to this repository", and the setting `markdown_path` of RenderCV does the same with no step.
- **A `.nav.yml` that puts the resume first.** Rejected: the file sets the order of the navigation, not the home page. `_md_to_url_key` gives the empty key only to `README.md` and to an `index.md` of the root, and the build reads no `index.md` of the root.
- **A change of the `# ` title with `sed` in the `Makefile`.** Rejected: RenderCV reads a template next to the input file, so no text edit after the render is necessary.
- **Templates of this repository for each section.** Rejected: only the head differs from the output that the owner accepted in `docs/resume.md`.
- **Remove `AGENTS.md` from the site here.** Rejected: the site build has no such option (dan-petty/devops-cli#10930), and the agents of this repository read the file.
