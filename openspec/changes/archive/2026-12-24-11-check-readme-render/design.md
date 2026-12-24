# Design: #11

The hook calls the target `check` of the `Makefile`, so a person, an agent and CI run one command. The render writes `README.md` in place. When the page was old, the check fails, and the work tree then holds the correct page for the commit.

The pattern of the hook takes each file in `markdown/`, because RenderCV reads each template of that folder before its own template of the same name.

## Rejected alternatives

- **A full render in the check.** Rejected: the Typst compiler downloads the package fontawesome from `packages.typst.org` (dan-petty/devtools#491), so the check would fail when that host does not answer. The page does not need the PDF.
- **A job of its own that runs `make check`.** Rejected: the job Pre-commit has the image with RenderCV already, and a hook also stops a wrong commit on a workstation.
- **A hook that refuses to run with no `rendercv` in `PATH`.** Rejected: a host with an older image or no image could then commit no change of the resume. The image of the job Pre-commit holds the command, so `uvx` does not run there.
