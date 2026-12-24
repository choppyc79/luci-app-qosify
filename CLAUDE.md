# CLAUDE.md

Rules for every Claude Code session on this repo, cloud or local.

## Project

- LuCI web UI for qosify (CAKE/eBPF QoS) on OpenWrt.
- `choppyc79/luci-app-qosify` is the main work. `choppyc79/qosify` is a fork of the daemon and the source of
  truth for features. `choppyc79/luci` is a fork of openwrt/luci, used only for upstream PRs.
- Main test target: OpenWrt 25.12-SNAPSHOT (apk) on rockchip/armv8.

## Layout

- `qosify-luci.sh` is the installer and the app. `VERSION=` is on line 3. The package files are heredocs in it:
  `00-defaults.conf`, the `qosify` UCI template, `cleanup`, the menu, ACL and rpcd files, `zip.js`, `main.js` and
  the Status page card `75_qosify.js` (all three `JSEOF`), and `qosify.css` (`CSSEOF`).
- `.github/scripts/extract.sh` pulls those files out the way the package `Makefile` does.
- `Makefile` builds the package from the installer (see Package feed).
- Installer-only, never upstream: the `?v=@VERSION@` cache-bust on the CSS link, the app files in keep.d (the
  package's keep.d lists only `/etc/qosify`), `migrate` and `feed`.

## Package feed

- `.github/workflows/feed.yml` builds signed packages on every push to `dev` (the `testing` feed) and `main`
  (the `stable` feed): ipk with the `x86_64-openwrt-24.10` SDK and apk with `x86_64-openwrt-25.12`, both from the
  `ghcr.io/openwrt/sdk` docker images run by `.github/scripts/sdk-build.sh` (not gh-action-sdk, which indexes
  every feed and fails on unrelated Makefiles).
- The package is `PKGARCH:=all`, so one build per format is enough. The workflow writes the version into the
  staged `Makefile` and rewrites `DEPENDS` to `EXTRA_DEPENDS`, so the SDK does not build qosify and its kernel
  modules from source. Keep `Build/Compile` free of shell `$$` variables.
- The packages are published to the `gh-pages` branch (keep it), served at
  `https://choppyc79.github.io/luci-app-qosify/{testing,stable}/{apk,ipk}/`. The public keys are in `feed/keys`.
- Signing uses the `APK_SIGNING_KEY` and `USIGN_SECRET_KEY` repository secrets, which the maintainer adds. Without them
  the build is skipped. Never ask for or accept private keys in chat.
- apk users add the feed with the `@qosify` tag and run `apk add luci-app-qosify@qosify`, because the official
  feed's `luci-app-qosify` has a higher version number. `README.md` has the install steps.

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
- Test every code change in the maintainer's OpenWrt test VM before pushing to `dev`. It installs the
  installer on a clean OpenWrt 25.12 x86_64 image and checks the service, CAKE, rpcd, the ACL and the page.
  Docs-only changes need no VM run.
- Say which checks could not be run (for example no BusyBox), and that nothing was tested on a router unless
  it was.

## Versions

- Every user-visible change bumps `VERSION=`, the README line and adds a dated CHANGELOG entry.
- Docs-only changes use a `docs:` subject and no version bump.
- `ROADMAP.md` lists only features being looked at or planned. No done items, tests, open tasks or checklists.

## Commits

- Split work into one commit per file or logical change, each with its own specific subject. Never one
  catch-all commit.
- Subject: `luci-app-qosify: lowercase title` (or `docs: ...`), 60 characters or fewer. A body is required,
  with lines of 100 characters or fewer.
- Author, committer and `Signed-off-by` are the maintainer's real name and email, as in the existing `Signed-off-by`
  lines. Set `git config user.name` and `user.email` to match before committing.
- Never add a `Claude-Session:` line or any Claude session link to a commit, PR or file. A
  `Co-Authored-By: Claude` line is fine, as it discloses AI use.
- Force-push only after the maintainer's OK, and only with `git push --force-with-lease --force-if-includes`.

## Workflow and PRs, step by step

`dev` is the working branch. `main` is this repo's stable, released code and its default branch. "master" means
openwrt/luci's upstream `master` branch, where `applications/luci-app-qosify` lives; it is reached only through
step 5.

1. **Work on dev.** Test each code change in the VM first (see Checks), then commit straight to `dev`,
   with no feature branches. Each push to `dev` builds the `testing` package feed.
2. **The maintainer tests dev** on a router, from the testing feed or the installer. Work moves on only once
   it is confirmed good.
3. **PR into main, only when the maintainer asks.** Changes reach `main` only this way, in small PRs that are easy to
   revert.
   - Claude cuts a short-lived branch from `dev`, named after what the PR is for
     (`luci-app-qosify-rules-files`), and opens the PR from it. Never open it from `dev` itself.
   - For only part of `dev`, cut the branch at an earlier `dev` commit, a version bump when the installer changed.
     Don't cherry-pick: the copies can conflict when `dev` is lined up again.
   - The branch must contain the tip of `main`. If it doesn't, merge `origin/main` into the branch.
   - Put the project's attribution header at the top of the body and set the maintainer as assignee.
   - The maintainer merges with **Create a merge commit** after every check passes, then deletes the PR branch, never
     `dev`. Squash and rebase rewrite the commits, so `dev` would no longer line up. Claude never merges into `main`.
4. **After the merge**, Claude lines `dev` up with `main` again, without a force-push:
   - `dev` has nothing newer: fast-forward it (`git push origin origin/main:refs/heads/dev`).
   - `dev` has newer commits: `git merge origin/main` on `dev`, then push.

   Each push to `main` builds the `stable` feed.

   **To undo a merged PR**, Claude runs `git revert -m 1 <merge commit>` on `dev`, then bumps to a new, higher version
   with a CHANGELOG entry, as package users are not offered a lower one. It reaches `main` by a PR as in step 3. To bring
   the change back later, revert the revert.
5. **Upstream openwrt/luci PRs** come only from `main`, via the `choppyc79/luci` fork: a feature branch there,
   then a PR into openwrt/luci `master`. Follow OpenWrt's guidelines and best practice (openwrt/luci CONTRIBUTING, the
   OpenWrt submitting-patches rules) and its AI policy:
   - First ask the maintainer for current versions, from these commands run on the router:

     ```sh
     ubus call system board | jsonfilter -e '@.release.description' -e '@.release.revision'
     cat /usr/share/ucode/luci/version.uc 2>/dev/null || cat /usr/lib/lua/luci/version.lua
     ```

   - Fill in the full PR template, with @hnyman as maintainer and the versions from the maintainer under Tested on.
   - Disclose AI use. The maintainer adds their own `Signed-off-by` on new upstream work; Claude never adds it.
   - No `.po` edits (translations go through Weblate). Subject `luci-app-qosify: lowercase title`, with a body.
     No merge commits.
   - Make 2–3 themed PRs (for example fixes, rule-file management, UI restyle), each split into per-change
     commits. The restyle PR explains that the cosmetic changes were mainly to make the app render properly in
     Footstrap.
   - Show the maintainer the title and body first. Claude can't open PRs on openwrt/luci: the maintainer opens
     them from the compare page.
6. **Review replies.** Claude writes short, simple reply text and the maintainer posts it; Claude never comments on PRs
   itself. Claude updates the branch by amend or rebase and force-pushes with lease after the maintainer's OK.
7. **After an upstream merge**, align `main` with what was merged, then line `dev` up with `main` as in step 4.
8. **Contributor PRs** target `dev`, as `CONTRIBUTING.md` says. The **Source branch** check fails a PR into
   `main` from a fork or from `dev` itself.

`main` is protected by the ruleset "Protect main". Claude cannot change rulesets, secrets or Pages settings, or
delete branches or workflow runs; the maintainer does those.

## Other rules

- Claude does all pushes itself and never hands out git commands to run instead.
- Release notes go in the forum thread
  <https://forum.openwrt.org/t/luci-app-for-qosify-luci-app-qosify/248979>. Claude drafts the post and the
  maintainer posts it.
