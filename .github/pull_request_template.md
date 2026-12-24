<!--
Open this PR against `dev`, not `main`: `main` only takes the maintainer's
PRs, from branches in this repo.
See CONTRIBUTING.md. Upstream PRs to openwrt/luci are made by the maintainer from
`main`, via a fork.

MUST:
- Bump VERSION in qosify-luci.sh and update README.md and CHANGELOG.md
  (`## vX.Y.Z — YYYY-MM-DD`) when qosify-luci.sh changes.
- Commit subject: '<topic>: lowercase title', 60 characters or fewer.
- A commit body (not empty), lines up to 100 characters.
- Signed-off-by on each commit (git commit --signoff), with a reachable email.
- No merge commits; do not edit .po files (Weblate).
- LF line endings; shell code must be POSIX/BusyBox ash.
-->

## Description


## Tested on
**OpenWrt version:** <!-- ubus call system board -->
**LuCI version:**
**Web browser(s):**

## Checklist
- [ ] This PR targets `dev`
- [ ] shellcheck -s dash is clean and `npm run lint` passes
- [ ] VERSION, README.md and CHANGELOG.md updated (not needed for docs-only changes)
- [ ] I have used AI or LLM in this pull request, and the description says what it was used for
