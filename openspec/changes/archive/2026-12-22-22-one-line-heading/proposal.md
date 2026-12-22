# Proposal: #22

## Why
The page of the resume starts with two lines: the heading "Resume of Daniel Petty" and the headline "Cloud DevOps" below it. The owner wants one line, "Dan Petty - Cloud DevOps" (#22).

## What Changes
- `markdown/Header.j2.md`: the heading is `# Dan Petty - <headline>`, and the separate headline line goes.
- `README.md`: the output of `make resume` with the new template.

## Capabilities
- Modified: `resume-page`.

## Impact
`README.md` and the home page of the Pages site start with the heading "Dan Petty - Cloud DevOps". The title of the browser tab becomes "Dan Petty - Cloud DevOps — resume". The PDF does not change: it keeps the name "Daniel Petty" and the headline of `resume.yaml`. The name of the PDF file does not change.

## Feasibility
- `make resume` with RenderCV 2.8 and the new template writes `# Dan Petty - Cloud DevOps` as line 1 of `README.md`, and no line that is only `Cloud DevOps`.
- `devops docs site build --renderer vue --strict --output <dir>` with devops-cli 0.407.0 writes `<h1 id="dan-petty---cloud-devops">Dan Petty - Cloud DevOps</h1>` into `<dir>/index.html`.
- The workflow `Pages` runs on a push to `main` that changes `README.md`, so the merge publishes the page.

## Existing Tool Considered
RenderCV reads the template `markdown/Header.j2.md` of this repository in place of its own. This change edits that template and adds no tool.
