# Contributing to luci-app-qosify

Thanks for helping. Please read this before opening a pull request.

## Branches

- **Open your pull request against `dev`, not `main`.** `main` is protected and only
  takes the maintainer's pull requests, from short-lived branches of this repo cut from
  `dev`; a PR into `main` from a fork fails the **Source branch** check. If you opened
  one by mistake, change its base branch to `dev` (Edit, next to the PR title).
- Fork the repo, branch from `dev` and push your branch to your fork.
- `dev` builds the testing package feed and `main` builds the stable one. Changes reach
  `main` and openwrt/luci only after they have been tested on `dev`.

## Code

- Shell is BusyBox **ash**: POSIX `sh` only, no bashisms, tabs for indentation. See
  [OpenWrt's shell guidelines](https://openwrt.org/docs/guide-developer/writing-scripts).
- The installer `qosify-luci.sh` embeds the LuCI app. Keep the JS in `main.js` in the style
  of LuCI's own views; ESLint runs with the same config as openwrt/luci.
- Do not edit `.po` or `.pot` translation files by hand in a code change; translations
  are handled through Weblate on openwrt/luci.
- Every qosify option the app shows must be a real qosify option.

Run the same checks as CI before you push:

```
shellcheck -s dash -S warning qosify-luci.sh .github/scripts/*.sh
busybox ash -n qosify-luci.sh
sh .github/scripts/extract.sh build/extracted
npm ci && npm run lint
sh .github/scripts/check_commits.sh origin/dev HEAD
```

## Version and changelog

Any change to `qosify-luci.sh` bumps `VERSION=` in it. In the same PR:

- set `Current version: **x.y.z**` in `README.md`;
- add a `## vx.y.z — YYYY-MM-DD` section to `CHANGELOG.md`.

The **Version consistency** check fails if these do not match.

Changes to the docs alone need no version bump: use a `docs: lowercase title` subject.

## Commits

- Subject: `<topic>: lowercase title`, 60 characters or fewer (80 is the hard limit).
- A commit message body is required, wrapped at 100 characters.
- Add `Signed-off-by: Your Name <you@example.com>` with `git commit --signoff`, using an
  address people can reach (not a GitHub noreply address).
- No merge commits in your PR: rebase on `dev` instead.

## CI checks

| Check | What it enforces |
|---|---|
| `ash / shellcheck` | shellcheck (POSIX sh) and a BusyBox ash parse of the installer and the extracted scripts |
| `ESLint JS/JSON/MD` | the openwrt/luci ESLint config over the extracted app files and the docs |
| `Version consistency` | VERSION, README and CHANGELOG agree |
| `Commit messages` | commit body present, subject and line lengths |
| `Source branch` | PRs into `main` come from a branch of this repo other than `dev` |
