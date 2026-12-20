# luci-app-qosify roadmap

Planning notes for the app. Kept on `dev` and updated as work lands. Last updated 2026-12-19.

## Done recently

- **Rules editor tidy-up**: the editor sits in a box like Quick Add and Dynamic Entries, uses the theme fonts and
  variables, and keeps its rows left aligned in Footstrap (3.2.20, 3.2.23, 3.2.32).
- **Config and rules files table** on the Advanced tab: Make active, Download, Upload and Delete per file, extra
  rules files in slots `01`–`05`, and Upload & Apply for several files at once (3.2.28–3.2.34).
- **dev review fixes** (3.2.35): Make active handles `option defaults` and quoted sections, Upload & Apply keeps
  the uploaded config's rule set, and Start, Stop and Restart are judged by the service state.

## Planned features

- **Several active rules files at once**
  - Today Make active loads one rules file only.
  - Add an on/off switch per file, so any mix of files can be active.
  - Switching edits `defaults` in `/etc/config/qosify` (add or remove the file path), then reloads qosify.
  - Show the current state per file and keep the one-file-at-a-time editor.

## Open items

- **Upstream openwrt/luci PR 9556** (prerm mktemp + `dns_q:` Quick Add): waiting for review. Claude drafts any
  replies to maintainers and Ash posts them.
- **Later upstream PRs** for the 3.2.14+ restyle and the rules file features: two or three themed PRs (fixes,
  rule-file management, UI restyle). Only from main, on a feature branch of choppyc79/luci, after PR 9556 merges.
  Needs current OpenWrt/LuCI versions from Ash first:
  - `ubus call system board | jsonfilter -e '@.release.description' -e '@.release.revision'`
  - `cat /usr/share/ucode/luci/version.uc 2>/dev/null || cat /usr/lib/lua/luci/version.lua`
- **Router test of dev** (Ash): Make active, Upload & Apply with the config and `00-defaults.conf` together, and
  Start/Restart.
- **dev → main PR**: only when Ash asks. Ash merges it after checks pass, then dev is fast-forwarded to main.
- **Protect main ruleset**: add the "Source branch" check (Ash's step in GitHub settings; Claude cannot change
  rulesets).
- **Live theme check**: confirm the 3.2.14+ restyle in real LuCI themes (bootstrap, material, openwrt-2020,
  footstrap; light and dark).

## Release checklist (each user-visible change)

- Bump VERSION and README, add a dated CHANGELOG heading.
- Commit to dev, one commit per change; keep subjects to 60 characters and wrap body lines at 100.
- CI: ESLint, shellcheck (POSIX sh), BusyBox `ash -n`, version check, commit-message check.
- Draft the forum post for Ash: <https://forum.openwrt.org/t/luci-app-for-qosify-luci-app-qosify/248979>
