# resume

The resume of Daniel Petty, kept as versioned source. One YAML file holds the content. [RenderCV](https://docs.rendercv.com) builds the PDF and the Markdown page from it.

## Files

| File | Holds |
| :--- | :--- |
| `resume.yaml` | The content, the design and the build settings. Edit only this file. |
| `docs/resume.md` | The Markdown page that RenderCV writes. Do not edit it by hand. |
| `build/` | The PDF and the Typst source that RenderCV writes. Git does not hold this folder. |
| `Makefile` | The build commands and the RenderCV version. |

## Build

The build needs [uv](https://docs.astral.sh/uv/).

```bash
make resume   # write build/daniel-petty-resume.pdf and docs/resume.md
make check    # fail when docs/resume.md is not the output of resume.yaml
```

## Change the resume

1. Edit `resume.yaml`.
2. Run `make resume` and read the PDF.
3. Commit `resume.yaml` and `docs/resume.md` together.

## Design

The colors of the PDF are the light values of the [devops-cli design tokens](https://github.com/dan-petty/devops-cli/blob/main/docs/DESIGN.md): `color.fg` for the text, `color.accent` for the name, the section titles and the links, and `color.fg-muted` for the footer. The font is Source Sans 3.
