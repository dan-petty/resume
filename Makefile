# RenderCV builds the resume from resume.yaml. The version is fixed here so that each build gives
# the same output. The build uses the rendercv command of PATH, which the devtools image holds. A
# host with no such command runs the fixed version with uvx.
RENDERCV_VERSION := 2.8
RENDERCV := $(if $(shell command -v rendercv 2>/dev/null),rendercv,uvx --from 'rendercv[full]==$(RENDERCV_VERSION)' rendercv)

.PHONY: resume check

# Write build/daniel-petty-resume.pdf and README.md.
resume:
	$(RENDERCV) render resume.yaml

# Fail when README.md is not the output of resume.yaml. The render writes only the Markdown page, so
# the check does not download the Typst package that a PDF needs. A pre-commit hook runs this target.
# git diff shows no difference for a file that Git does not hold, so git ls-files fails for it first.
check:
	$(RENDERCV) render --dont-generate-typst resume.yaml
	git ls-files --error-unmatch README.md
	git diff --exit-code -- README.md
