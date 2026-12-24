#!/usr/bin/env bash
# Open the issue "Sync LinkedIn and Dice to <tag>" for a release that changes the text of the resume.
#
# LinkedIn and Dice give a personal account no API that writes a profile, so the owner changes the
# two profiles by hand. This script says when that task is due and gives the changed text: the
# difference of README.md between the release before and the commit of this release. README.md is
# the Markdown output of resume.yaml, so its difference is the changed text of the resume.
#
# Environment: TAG (the tag of the release), SHA (the commit of the release), GITHUB_REPOSITORY,
# GITHUB_REPOSITORY_OWNER and GH_TOKEN. With DRY_RUN=1 the script prints the title and the body and
# opens no issue. The clone must hold the tags of the releases before (a full fetch).
set -euo pipefail

tag="${TAG:?Set TAG to the tag of the release.}"
sha="${SHA:?Set SHA to the commit of the release.}"
repo="${GITHUB_REPOSITORY:?Set GITHUB_REPOSITORY to OWNER/NAME.}"
owner="${GITHUB_REPOSITORY_OWNER:-${repo%%/*}}"
pdf="daniel-petty-resume.pdf"
# GitHub refuses an issue body of more than 65536 characters. The limit leaves room for the rest.
max_diff_bytes=50000

# A wrong commit or a clone with no history must not look like "no release before".
if ! git rev-parse --verify --quiet "${sha}^{commit}" > /dev/null; then
  echo "::error::The clone does not hold the commit ${sha}."
  exit 1
fi
if [ "$(git rev-parse --is-shallow-repository)" = "true" ]; then
  echo "::error::The clone is shallow, so the tags of the releases before can be absent. Fetch all history."
  exit 1
fi
# The release commit has its own tag, so the release before is the newest tag of its parent.
if ! git rev-parse --verify --quiet "${sha}^" > /dev/null \
  || [ -z "$(git tag --list 'v*' --merged "${sha}^")" ]; then
  echo "::notice::No release is before ${tag}: no profile sync issue."
  exit 0
fi
previous="$(git describe --tags --abbrev=0 --match 'v*' "${sha}^")"
if git diff --quiet "$previous" "$sha" -- README.md; then
  echo "::notice::README.md is equal in ${previous} and ${tag}: no profile sync issue."
  exit 0
fi

title="Sync LinkedIn and Dice to ${tag}"
body="$(mktemp)"
trap 'rm -f "$body"' EXIT

# The lines of the difference from the first hunk on, with no file header.
diff_text="$(git diff --unified=1 "$previous" "$sha" -- README.md | sed -n '/^@@/,$p')"
cut_note=""
if [ "${#diff_text}" -gt "$max_diff_bytes" ]; then
  diff_text="${diff_text:0:$max_diff_bytes}"
  cut_note="The difference is cut here. Read all of it at https://github.com/${repo}/compare/${previous}...${tag}."
fi

{
  cat <<HEAD
The release ${tag} changes the text of the resume. The LinkedIn profile and the Dice profile do not follow by themselves: neither site gives a personal account a way to write a profile from a program. Change both profiles by hand, then close this issue.

- PDF of this release: https://github.com/${repo}/releases/download/${tag}/${pdf}
- Page: https://github.com/${repo}/blob/${tag}/README.md
- All changes: https://github.com/${repo}/compare/${previous}...${tag}

## Changed text

A line with \`+\` is new text. A line with \`-\` is text that the release removed.

\`\`\`\`diff
HEAD
  printf '%s\n' "$diff_text"
  cat <<TAIL
\`\`\`\`

${cut_note}

## Where the text goes

| Part of the resume | LinkedIn field |
| :--- | :--- |
| Heading (name and headline) | Headline |
| Summary | About |
| Technical proficiencies | Skills |
| Public projects | Projects |
| Experience, Earlier experience | Experience, one position for each entry |
| Education | Education |
| Certifications | Licenses & certifications |

At an upload of a resume, Dice offers to read the skills from it. Correct each other field of the Dice profile by hand.

## LinkedIn

- [ ] Change each field that holds changed text.
- [ ] Replace the resume that LinkedIn keeps for job applications with the PDF of this release.

## Dice

- [ ] Upload the PDF of this release as the resume. Recruiters can filter on "Resume Last Updated".
- [ ] Correct each profile field that holds changed text.
TAIL
} > "$body"

if [ "${DRY_RUN:-0}" = "1" ]; then
  printf 'TITLE: %s\n\n' "$title"
  cat "$body"
  exit 0
fi

# A second run for the same tag opens no second issue.
titles="$(gh issue list --repo "$repo" --state all --search "\"${title}\" in:title" \
  --json title --jq '.[].title')"
if printf '%s\n' "$titles" | grep -Fxq -- "$title"; then
  echo "::notice::The issue \"${title}\" is there already: no second issue."
  exit 0
fi

gh issue create --repo "$repo" --title "$title" --body-file "$body" \
  --label "owner/human" --label "type/task" --assignee "$owner"
