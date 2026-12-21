# RenderCV builds the resume from resume.yaml. The version is fixed here so that each build gives
# the same output. The build uses the rendercv command of PATH, which the devtools image holds. A
# host with no such command runs the fixed version with uvx.
RENDERCV_VERSION := 2.8
RENDERCV := $(if $(shell command -v rendercv 2>/dev/null),rendercv,uvx --from 'rendercv[full]==$(RENDERCV_VERSION)' rendercv)

.PHONY: resume check

# Write build/daniel-petty-resume.pdf and docs/resume.md.
resume:
	$(RENDERCV) render resume.yaml

# Fail when docs/resume.md is not the output of resume.yaml.
check: resume
	git diff --exit-code -- docs/resume.md
