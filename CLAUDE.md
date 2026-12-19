# CLAUDE.md

Rules for every Claude Code session on this repo, cloud or local. Ash owns the project and is not a developer
by trade.

## Project

- LuCI web UI for qosify (CAKE/eBPF QoS) on OpenWrt.
- `choppyc79/luci-app-qosify` is the main work. `choppyc79/qosify` is a fork of the daemon and the source of
  truth for features. `choppyc79/luci` is a fork of openwrt/luci, used only for upstream PRs.
- Ash's router runs OpenWrt 25.12-SNAPSHOT (apk) on rockchip/armv8.

## Layout

- `qosify-luci.sh` is the installer and the app. `VERSION=` is on line 3. The package files are heredocs in it:
  `00-defaults.conf`, the `qosify` UCI template, `cleanup`, the menu, ACL and rpcd files, `main.js` (`JSEOF`)
  and `qosify.css` (`CSSEOF`).
- `.github/scripts/extract.sh` pulls those files out the way the package `Makefile` does.
- `Makefile` builds the package from the installer. GitHub Actions builds signed apk and ipk packages to GitHub
  Pages on the `gh-pages` branch (keep it): the `testing` feed from `dev`, `stable` from `main`. apk users install
  with the `@qosify` tag.
- Installer-only, never upstream: the `?v=@VERSION@` cache-bust on the CSS link, keep.d and `migrate`.

## Behaviour of the app

- Every qosify feature must be available in the app, and the app follows qosify's own behaviour. Every option,
  ubus method, reply field and validation rule must exist in the daemon or `qosify.init`; nothing is invented.
  Example: qosify skips a rule that names an unknown class, so the app saves and applies it and only shows a
  warning.
- Ground truth: the daemon (`ubus.c`, `map.c`, `interface.c`, `dns.c`, `loader.c`) and
  `openwrt/openwrt` `package/network/config/qosify/files/` (`qosify.init` and friends). Support the qosify
  builds users run (24.10, 25.12, master): render only what a reply contains and degrade quietly when a method
  or field is missing.

## Code standards

- Shell is BusyBox ash (POSIX sh) and follows OpenWrt best practice: no bashisms, tabs, `mktemp` for temp
  files, uci/ubus/jsonfilter where they fit, procd and rc.common.
- JS follows LuCI client-side view conventions. New UI strings go in `_()`. Values from config, rules files or
  ubus replies go in as text, never as innerHTML. rpc calls that must fail visibly use `reject:true`.
- Styling uses LuCI theme classes and CSS variables, so it works in bootstrap, material, openwrt-2020 and
  footstrap, light and dark. No hard-coded colours beyond the tin colours. Footstrap has its own layout quirks
  (for example `.cbi-value` rows use `justify-content: space-between`), so check it as well.
- Keep edits surgical: no rewrites, refactors or appearance changes that were not asked for.
- Files are LF only.

## Checks

Every change must pass CI. Run the same checks before pushing:

```sh
shellcheck -s dash -S warning qosify-luci.sh .github/scripts/*.sh
busybox ash -n qosify-luci.sh
sh .github/scripts/extract.sh build/extracted
npm ci && npm run lint
sh .github/scripts/check_commits.sh origin/dev HEAD
```

- ESLint uses the openwrt/luci config and also lints the Markdown files named in `package.json`.
- The version check needs `VERSION=`, `Current version: **x.y.z**` in `README.md` and a
  `## vx.y.z — YYYY-MM-DD` heading in `CHANGELOG.md` to match.
- Say which checks could not be run (for example no BusyBox), and that nothing was tested on a router unless
  it was.

## Versions

- Every user-visible change bumps `VERSION=`, the README line and adds a dated CHANGELOG entry.
- Docs-only changes use a `docs:` subject and no version bump.
- `ROADMAP.md` lists only features being looked at or planned. No done items, tests, open tasks or checklists.

## Git workflow

- `main` is the master branch: the stable, released code and the default branch. `dev` is the working branch.
- All work is done on `dev`: commit straight to it. A branch, when one is needed, is cut from `dev`.
- Changes reach `main` only by a PR from `dev` (or a branch cut from `dev`) into `main`, opened when Ash asks.
  Ash merges it after the checks pass; Claude never merges into `main`. After a merge into `main`, fast-forward
  `dev` to `main` (`git push origin origin/main:refs/heads/dev`).
- `main` is protected by the ruleset "Protect main". Claude cannot change rulesets, secrets or Pages settings,
  or delete branches or workflow runs, so give Ash exact click-by-click steps for those.
- Split work into one commit per file or logical change, each with its own specific subject. Never one
  catch-all commit.
- Subject: `luci-app-qosify: lowercase title` (or `docs: ...`), 60 characters or fewer. A body is required,
  with lines of 100 characters or fewer.
- Author, committer and `Signed-off-by` are Ash's real name and email, as in the existing `Signed-off-by`
  lines. Set `git config user.name` and `user.email` to match before committing.
- Never add a `Claude-Session:` line or any Claude session link to a commit, PR or file. A
  `Co-Authored-By: Claude` line is fine, as it discloses AI use.
- Force-push only after Ash's OK, and only with `git push --force-with-lease --force-if-includes`.

## Upstream (openwrt/luci)

- Upstream PRs come only from `main`, via the `choppyc79/luci` fork of openwrt/luci: a feature branch there,
  then a PR into openwrt/luci. Follow OpenWrt's guidelines and best practice (openwrt/luci CONTRIBUTING, the
  OpenWrt submitting-patches rules) and its AI policy:
  - disclose AI use;
  - Ash adds their own `Signed-off-by` on new upstream work; Claude never adds it;
  - no `.po` edits (translations go through Weblate);
  - subject `luci-app-qosify: lowercase title`, with a body; no merge commits (rebase instead);
  - fill in the full PR template, with @hnyman as maintainer.
- Prefer a few themed PRs over many small ones.
- Before each upstream PR, ask Ash for current versions and give these commands to run on the router over SSH:

  ```sh
  ubus call system board | jsonfilter -e '@.release.description' -e '@.release.revision'
  cat /usr/share/ucode/luci/version.uc 2>/dev/null || cat /usr/lib/lua/luci/version.lua
  ```

- Claude can't open PRs on openwrt/luci. Ash opens them from the compare page.

## Working with Ash

- Never give Ash git or Git Bash commands to run on Windows. Claude does all pushes itself.
- Give exact copy-paste commands and click-by-click steps, and say which machine to run them on (the router
  over SSH, or Windows).
- Claude writes PR review replies, short and simple, and Ash posts them. Claude never comments on PRs itself.
- Never ask for or accept private keys in chat.
- Release notes go in the forum thread
  <https://forum.openwrt.org/t/luci-app-for-qosify-luci-app-qosify/248979>. Claude drafts the post and Ash posts
  it.
