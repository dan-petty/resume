# RenderCV builds the resume from resume.yaml. The version is fixed here so that each build gives
# the same output.
RENDERCV_VERSION := 2.8

.PHONY: resume check

# Write build/daniel-petty-resume.pdf and docs/resume.md.
resume:
	uvx --from 'rendercv[full]==$(RENDERCV_VERSION)' rendercv render resume.yaml

# Fail when docs/resume.md is not the output of resume.yaml.
check: resume
	git diff --exit-code -- docs/resume.md
