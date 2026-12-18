<!--
Workflow: work on `dev`, PR dev into `main` when happy. Upstream PRs to
openwrt/luci are made only from `main`, via the fork, never from this repo's
`main` branch directly.

MUST:
- Bump VERSION in qosify-luci.sh and update README.md and CHANGELOG.md.
- Commit subject: '<package name>: title', title starting in lowercase.
- A commit body (not empty), lines up to 100 characters.
- Signed-off-by on each commit (git commit --signoff).
- LF line endings; shell code must be POSIX/BusyBox ash.
-->

## Description


## Tested on
**OpenWrt version:** <!-- ubus call system board -->
**LuCI version:**
**Web browser(s):**

## Checklist
- [ ] shellcheck -s dash is clean
- [ ] VERSION, README.md and CHANGELOG.md updated
- [ ] I have used AI or LLM in this pull request, and the description says what it was used for
