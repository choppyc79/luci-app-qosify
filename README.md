# luci-app-qosify

A LuCI web interface for [qosify](https://github.com/openwrt/qosify) on OpenWrt and ImmortalWrt.

qosify sets up CAKE traffic shaping and uses an eBPF classifier to mark each packet's DSCP field,
so voice, video, bulk and best-effort traffic land in the right CAKE tin. This app puts all of it
on one page under **Network → QoSify**: turn shaping on, set your bandwidth, edit the config and
classification rules, and watch what qosify is doing. Every setting is a real qosify option —
nothing is added on top.

Current version: **3.3.1** — see [CHANGELOG.md](CHANGELOG.md).

## Screenshots

**Overview** has the service, the rules, the interfaces and the quick settings on one page:

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/screenshots/overview-dark.png">
  <img alt="Overview tab: service status, active rule set, wan interface, class counters, quick settings and files" src="docs/screenshots/overview-light.png">
</picture>

**Live** graphs each CAKE tin and class while the tab is open:

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/screenshots/live-dark.png">
  <img alt="Live tab: throughput by tin, traffic share, queue delay and drops, packets per class" src="docs/screenshots/live-light.png">
</picture>

Version 3.3.1 on OpenWrt 25.12 with the default theme. The traffic figures are sample data.

## Quick start

1. Install (below), then open **Network → QoSify**. If LuCI was already open, use a new tab or log in
   again, because an open tab keeps its old menu.
2. On **Overview**, in the quick settings, tick **QoS Enabled** and set **Upload** and
   **Download bandwidth** to a little under your measured line speed.
3. Click **Save & Apply**. The Service status turns green once qosify is shaping.

The shipped config has QoS disabled, so nothing is shaped until you do this.

## Install

On snapshots, install the package: `apk add luci-app-qosify`. If you used the installer before, run
`sh /root/qosify-luci.sh migrate` instead.

On 24.10, 25.12 or any other build, use the installer:

```
wget -O /root/qosify-luci.sh https://raw.githubusercontent.com/choppyc79/luci-app-qosify/main/qosify-luci.sh
sh /root/qosify-luci.sh install
```

For the `dev` test build, use `dev` in place of `main` in the URL.

`curl -o /root/qosify-luci.sh <same URL>` works too. The installer adds `qosify` if it is missing,
writes the app files, creates default configs without overwriting yours, reloads rpcd and restarts
the web server.

### Early-access feed

Builds from `main` (`stable`) and `dev` (`testing`) are published as signed feeds, ahead of
openwrt/luci. Replace `stable` with `testing` for the `dev` build. The `stable` feed has content
once `dev` has been merged into `main`.
The feed page, <https://choppyc79.github.io/luci-app-qosify/>, lists the same commands.

On 25.12 and snapshots (apk). The official snapshot feed carries a `luci-app-qosify` with a higher
version number, so this feed is added with a tag and the package is installed from that tag:

```
wget -O /etc/apk/keys/qosify-feed-apk.pem https://choppyc79.github.io/luci-app-qosify/keys/qosify-feed-apk.pem
echo /etc/apk/keys/qosify-feed-apk.pem >> /etc/sysupgrade.conf
echo "@qosify https://choppyc79.github.io/luci-app-qosify/stable/apk/packages.adb" >> /etc/apk/repositories.d/customfeeds.list
apk update && apk add luci-app-qosify@qosify
```

The `sysupgrade.conf` line keeps the key over a sysupgrade, which keeps the feed line by itself.
Without the key, `apk upgrade` stops on the feed.

On 24.10 and older (opkg), not yet tested on a router:

```
wget -O /tmp/qosify-feed.pub https://choppyc79.github.io/luci-app-qosify/keys/qosify-feed-usign.pub
opkg-key add /tmp/qosify-feed.pub
echo "src/gz qosify_luci https://choppyc79.github.io/luci-app-qosify/stable/ipk" >> /etc/opkg/customfeeds.conf
opkg update && opkg install luci-app-qosify
```

If you used the installer before, run `sh /root/qosify-luci.sh migrate` in place of the last line.

### Switching feeds

The installer can set the feed for you, on apk and opkg. It adds the key, keeps a single
feed line (so the two feeds are never listed together) and installs or upgrades the package from
that feed. Run it on the router over SSH, with `stable` or `testing` at the end:

```
wget -O - https://raw.githubusercontent.com/choppyc79/luci-app-qosify/main/qosify-luci.sh | sh -s feed stable
```

Run it again with the other name to switch back. If the app was installed with the installer, it
moves it to the package as `migrate` does.

To switch by hand instead, change `testing` to `stable` (or the other way round) in your feed line,
in `/etc/apk/repositories.d/customfeeds.list` on apk or `/etc/opkg/customfeeds.conf` on opkg, then
run `apk update && apk add -u luci-app-qosify@qosify` or `opkg update && opkg upgrade luci-app-qosify`.
**System → Software → Configure apk…** (or **Configure opkg…**) in LuCI edits the same file.

To stop using the feed, delete its line from that file and its key: `/etc/apk/keys/qosify-feed-apk.pem`
on apk (and the line for it in `/etc/sysupgrade.conf`) or `/etc/opkg/keys/2cb477ff2de83b1e` on opkg.
On apk, run `apk add luci-app-qosify` first to drop the `@qosify` tag, or `apk del luci-app-qosify` to
remove the app. With the tag still set and the feed line gone, apk refuses every install and upgrade.

apk and opkg do not install an older version, so after moving to `stable` you keep the newer
`testing` build until `stable` reaches the same version or a later one.

### Installer commands

| Command | What it does |
| --- | --- |
| `install` | Install qosify if needed, the app and default configs, then restart services (qosify only when its autostart is on) |
| `files` | Write the app files only — no packages, no restarts (for ImageBuilder) |
| `reset` | Put both config files back to qosify defaults and restart qosify |
| `uninstall` | Remove the app, qosify, both configs and the early-access feed, plus the `clsact` and `ifb-dns` qosify leaves behind; other rules files stay in `/etc/qosify` |
| `migrate` | Switch to the `luci-app-qosify` package, keeping both config files; restores the script install if the package is not available. If the package was added over a script install, clear what the script left |
| `feed stable` or `feed testing` | Use that early-access feed (one feed line, key added) and install or upgrade the package from it |

`install`, `files`, `uninstall` and `reset` refuse to run when the app is installed as a package —
use apk/opkg for it then.

### Requirements

- OpenWrt 24.10, 25.12 or snapshot with LuCI
- `wget` or `curl` for the installer

| qosify build | Class bytes, DSCP and DNS stats, NQB | `multiqueue` |
| --- | --- | --- |
| 24.10, 25.12 (`1501e09`) | – | – |
| snapshot before 2026-10-16 (`beeb87e`) | ✓ | – |
| snapshot from 2026-10-16 (`b3ee50e`) | ✓ | ✓ |
| snapshot from 2026-11-03 (`143d71d`) | ✓ | ✓ |

`b3ee50e` also takes port 65535 and applies `+` values as documented; the app follows the
build it finds. `143d71d` drops a bandwidth, `mode` or CAKE option value with any character
but letters, digits, spaces, dots, underscores and hyphens; the app refuses those on every build.

The app reads what the running qosify reports and hides what it lacks.

**25.12 and snapshots:** `qosify.init` applies its config from `service_running`, which procd runs
by itself shortly after every start, respawn and boot. The app's Start, Restart and Save & Apply
also send a reload and wait for it, so the page shows the new state straight away.

## The tabs

### Overview

- **Service** and **Rules** — two boxes: the status (green shaping, amber running but idle, red
  stopped), uptime, autostart and whether the init script is there; and the active rule set, how many
  rules files are loaded, how many interfaces are shaping and the entries in qosify's map.
- **Interface boxes** — one per interface or device, with its state, device, and ingress and egress
  with the bandwidth set for it (*unlimited* with none, only *yes* when the config has no section for
  it). When two active entries share one device, as `wan` and `wan6` often do, the second box says so:
  qosify stops shaping the device when either one stops.
- **Counters** — the four busiest classes by packets with their share, and the DNS cache hits and
  misses, as far as the running qosify reports them. The Counters tab has the full list.
- **Service bar** — **Disable autostart** or **Enable autostart**, Start, Restart, Reload, Reload
  Rules and Stop. **Reload** re-sends the whole config; **Reload Rules** only re-reads the rule
  files, which is all a rules edit needs. A save that removes or disables one of two entries sharing
  a device restarts qosify instead, so the other one keeps shaping.
- **Files** — the UCI config and all rule files, with whether each is active, its entries, size and
  last change.
- **Quick settings** — edits one interface or device section directly, in four tabs:
  - **Basic**: QoS Enabled, interface or device name, upload/download bandwidth, queueing mode
    (`diffserv4` by default)
  - **Shaping**: download and upload shaping, automatic download rate, NAT awareness, host
    isolation, and Multiqueue CAKE (`cake_mq`) where `qosify.init` passes `multiqueue` and the
    section's device has more than one queue (never on PPPoE)
  - **Overhead**: overhead preset, plus manual and encapsulation overhead (shown only for
    `manual`), MPU and VLAN tags
  - **More**: extra CAKE options for ingress, egress or both

  All four tabs are the height of the tallest, so switching tabs never moves the page.

Values are checked before saving (bandwidth that `tc` might still accept only warns). Save & Apply
writes every field shown into the file as it is on disk now; other lines in the file are kept. If the
file changed on disk since the page loaded, you are asked first.

### Config

An editor for `/etc/config/qosify` that checks the config when you save and warns about settings
qosify will quietly ignore — a section with no `name` or a name over 15 characters, more than 16
classes, `nat` without `host_isolate`, manual overhead without `overhead_type manual`, an invalid
`mode`, rate or overhead value, a non-numeric integer key, both directions off, no bandwidth, a
codepoint in `dscp_default_tcp` or `dscp_default_udp` (only a class name there marks traffic), or
`option nat 'true'` (qosify reads that as off; use `1`). A value that reaches `tc`, the overhead
keys included, may hold only letters, digits, spaces, dots, underscores and hyphens; anything else
blocks the save. So does a file `uci` cannot read, such as one with a mistyped keyword, a hyphen in
a section name, or one name used by two section types. If the file changed on disk since the page
loaded, you are asked before it is overwritten. An empty config is never saved, as it would stop all
shaping. **Revert** drops your edits and loads the file from the router again; qosify is not touched.

**Quick Add** builds `defaults`, `class`, `alias`, `interface` and `device` sections from
dropdowns, with each option explained underneath. **Reference** lists your classes, the DSCP
values qosify accepts and the defaults it uses when a key is missing.

### Rules

qosify loads only the active rule set: the files the UCI `list defaults` names. The app keeps one
file active at a time and switches between them with **Make active** (Advanced tab) or the tick box below.

The file selector lists the existing `/etc/qosify/*.conf` files and opens on the active rule set
(the first one if several are loaded), or on `00-defaults.conf` when none is known to be active.
Switching files and refreshing the page status preserve each file's draft during the current page
session. **Save & Apply** checks the selected file for changes on disk. A file that is not the
active rule set can be edited and shows a warning. **Make active on save** in the title bar is ticked
by default, so saving switches qosify to that file; untick it to save without switching, which
leaves the running qosify alone. **Revert** drops your edits to the selected file, and saving a
file without any rules asks first.

**Quick Add** builds one rule at a time for any match qosify supports: TCP/UDP ports and ranges,
IPv4/IPv6 addresses, `dns:` patterns and regex, `dns_c:` and `dns_q:` (qosify loads both like
`dns:`; its README leaves `dns_q:` out), with an "only if unset" option for the `+` prefix (not
honoured on 24.10 and 25.12). **Mapping file syntax** below it explains each match. Rules are
checked the way qosify reads them: ports 1–65534 (1–65535 from `b3ee50e`), single addresses (no
CIDR), and targets that are defined classes or valid DSCP values. A line qosify would skip is
reported rather than silently saved, and so is a `dns:` pattern with a capital letter, which qosify
drops on every second reload.

If a rule names a class that is not defined in `/etc/config/qosify` (`config class`) and is not a
valid DSCP value, a warning lists the class names after the file is saved or uploaded. The file is
still saved and applied, and qosify keeps running: it skips the lines it cannot parse and loads the
rest. Add the class on the Config tab, or fix the name, and save again. This is the same
approach as other OpenWrt free-text editors, which warn about content they cannot validate rather
than refusing to save. Problems that would make qosify misread the file, such as binary data or a line
over 1023 characters, are refused instead.

**Dynamic Entries** sends `ubus call qosify add` straight to the running qosify and lists the live
entries, ports first, with their remaining timeout and a Remove button (`ubus call qosify remove`).
Entries are not saved: a restart drops them. A port or dns entry expires after its timeout (`-1` for
none); an address stays at least 300 s longer, and as long as it has traffic. One on a match from
the rules file overrides that rule, and once the rules are loaded again it stays until you remove
it. When the active rules cover more than 7000 ports the entries are not listed, because `ubus call
qosify dump` cannot answer.

### Status

The plain `qosify-status` output, CAKE's statistics for egress and ingress, refreshed at LuCI's
refresh interval while the tab is open. The text is sized so that the tins fit the box; only eight
tins on a phone scroll sideways.

### Counters

Tables only; the graphs are on the Live tab. The heading of a share column says whether it goes by
bytes or packets. **Reset counters** is at the bottom right. The figures at the top are the traffic and
packets qosify classified, the DNS cache hit rate and the map entries, each only when qosify reports
it. On 24.10 and 25.12 qosify counts no bytes, so CAKE's own **Downloaded** and **Uploaded** totals
take that place.

- **Download (ingress)** and **Upload (egress)** — CAKE's own counters from `qosify-status`, a box
  per direction: each tin's packets, bytes, share, average delay and drops, and the total. Hover
  a row for its ECN marks. Interfaces running the same mode are added together, with the
  longest delay kept. A direction on `cake_mq` is missing: its tin counters are per queue and
  `qosify-status` prints only the total.
- **Traffic by Class** — what qosify classified, a row per class with traffic, busiest first, with
  its codepoint and a total. Past ten rows the list scrolls in its box, as in Traffic by DSCP.
  qosify counts a class before flow detection moves some of its flows to `dscp_prio` or
  `dscp_bulk`, so such a class is counted in full here; Traffic by DSCP shows where those flows
  leave. qosify's `tcp_default`/`udp_default` count as classes unless the default names
  one, and are shown as CS0: a codepoint there marks nothing. Under it, one `get_stats` line with the
  last reload and DNS cache (snapshots only). On 24.10 and 25.12 qosify reports packets only per
  class, so its shares go by packets there, with a note.
- **Traffic by DSCP** — traffic per DSCP codepoint from `get_stats`: the codepoints packets
  really leave the classifier with, flow detection included. Only on snapshots.
- **DNS Entries** — hits and traffic per `dns:` rule, most traffic first: the top 5, and with
  **Show all** the full list in a box that scrolls. Only on snapshots (qosify `beeb87e`); on 24.10
  and 25.12 the running qosify does not report them. When the active rules cover more than 7000
  ports, only rules with traffic are listed, because `dump` cannot answer.
- **Reset counters** — `get_stats` with `reset`; the CAKE tin counters belong to `tc` and are kept.

The class and tin views count different things and are not expected to match. qosify counts both
directions: your classes since the config was last applied (Save & Apply, Reload or a restart), DSCP
and DNS since qosify started. `tcp_default` and `udp_default` differ while their default is unset or a
codepoint: Reload Rules zeroes them, and applying the config keeps them if it is unset or `CS0`. The
last reload time is that of the last start or Reload Rules, not the start of these figures. **Reset
counters** starts them all together. CAKE counts each direction since its qdisc was created. While
qosify is stopped the tab is cleared rather than showing stale numbers.

### Live

Graphs that fill in while the tab is open. Queue delay and the class shares show at once, and the
rates after about two seconds, as they need two readings. The readings stay in the browser until the
page is reloaded, so the graphs are still there when you come back from another tab. Nothing is
stored on the router, and nothing is read while the page is in the background. **Download** and **Upload** pick the
direction, next to a window of 1, 5 or 10 minutes and **Pause**.

- **Throughput by tin** — each CAKE tin's rate over time, with a readout under the pointer and the
  current rate beside its name.
- **Traffic by tin** — each tin's part of the traffic in the window.
- **Queue delay and drops** — CAKE's average delay per tin now, and the drops in the window.
- **Packets per class** — the six busiest classes. Hover over the graph, or tap it, for the class
  names and their rates. Classes in one tin share its colour, so the second is dashed.
- **DNS cache** — the hit rate since the counters began and its course over the window (snapshots
  only).
- **Share by tin and class** — each class's packets in the window and its part of the total, under
  its tin. qosify counts both directions together here. Every class counted so far is listed, and a
  tin without one is left out. The first reading shows the share since the counters began. A long
  list scrolls in its box.
  With no single CAKE mode, or in a read-only session, the classes are listed without tins.

### Advanced

- **Config and rules files** — one table with `/etc/config/qosify` and every `/etc/qosify/*.conf`
  file, its status, entries, size and last change, and fixed buttons on each row, greyed out where
  they do not apply:
  - **Make active** makes that rules file the only active rule set (rules files only).
  - **Download** saves the file as it is on the router. It works in read-only sessions too.
  - **Upload** picks a replacement file for that row (× removes it). **Upload & Apply** under the
    table checks every picked file (47 KB max each, UTF-8 text), writes the config before the rules
    and reloads qosify once if it loads any of them. Uploading `00-defaults.conf` on its own also
    makes it the only active file.
  - **Delete** removes an extra rules file. `00-defaults.conf` is the base set and cannot be deleted.
- **Upload new rules file…** — adds a file in a free slot, `01` to `05`, saved as `NN-name.conf` so
  it sorts after `00-defaults.conf`. It is not active until you use **Make active**, unless
  `list defaults` still holds the shipped `/etc/qosify/*.conf`, which loads every file.
- **Download all configs (.zip)** — `etc/config/qosify` and every regular `etc/qosify/*.conf` file,
  active or not, as the saved bytes. File access requires regular files with a single hard link in
  the standard root-owned directories. A filename containing a backslash produces a ZIP error
  because some extractors interpret it as a directory separator.
- **Restore from .zip…** — restore a backup ZIP in one go. The config and the `00-defaults.conf` and
  `01-` to `05-` rules files in it replace the files of the same name and qosify reloads once if it
  loads any of them; other rules files on the router are kept, and anything else in the ZIP is
  listed in the confirmation and left out. Each file is checked as an upload is, and nothing is
  written unless all pass. ZIPs made again by a desktop tool (deflated, or under a top folder) work
  too. Encrypted and ZIP64 files are refused.
- **Maintenance** — **Check Devices** picks up a device that appeared after qosify started, or stops
  one that has gone, without a restart. The result shows in the interface boxes on Overview.
- **Defaults** — **Reset** puts both files back to qosify's defaults and makes `00-defaults.conf`
  the only active rules file, after a confirmation. Other rules files stay on disk and shaping is
  left disabled.

## Status → Overview

A **QoSify** card joins LuCI's Status → Overview page with three of the Overview tab's boxes side by
side: **Service** (status, uptime, autostart, the init script), **Rules** (the active rule set, how
many rules files are loaded, how many interfaces are shaping) and the
`wan` interface with its state, device, and ingress and egress rate (*unlimited* with no bandwidth
set, *no* for a direction that is not shaped). Without a `wan` interface every interface and device
gets a box. Its badges are green, yellow and red as in the app on every theme, and it keeps its row
lines under footstrap. It refreshes with the page at four ubus calls and no forks, hides with the
card's **Hide**, and is not shown to a user without this app's ACL or when qosify is not installed.

## Good to know

**Read-only users** get a read-only page: editors, Quick Add and service buttons are disabled.
Downloads, Counters and Live still work, apart from what CAKE counts per tin. **Reset counters** is disabled
for them, but rpcd cannot limit `get_stats` by argument, so a read-only session can still zero
qosify's counters with a direct ubus call.

**Write access is close to root access.** On 24.10 and 25.12 qosify runs the bandwidth, mode and CAKE
option values through a root shell. The page refuses unsafe values, but a direct ubus call bypasses
the page, so give this app's write group only to users you trust with root. qosify `143d71d`
(snapshots) filters these values itself.

**Unknown status** — if rpcd does not answer a status call (often an old ACL after an upgrade), the
page shows an amber **Unknown** rather than guessing, and a Stop never cleans up on an unanswered
call. `/etc/init.d/rpcd reload` usually clears it, without logging anyone out.

**Stop and uninstall** only remove what qosify created, on the devices of enabled sections and on any
device that still carries qosify's filters. Another shaper such as SQM on the same device is left alone.

**Sysupgrade** — the installer lists its files and `/etc/qosify` in `/lib/upgrade/keep.d/luci-app-qosify`,
so the app and every mapping file survive sysupgrade, attended sysupgrade and owut. The package lists
only `/etc/qosify` there, which keeps your mapping files. A stock image does not include qosify itself,
so the page stays hidden until you run `sh /root/qosify-luci.sh install` (or install the package)
again; your config and rules files are kept.

## Custom firmware

**ImageBuilder:** add `qosify rpcd-mod-ucode ucode-mod-fs ucode-mod-uci` to your package list, put
the installer at `files/usr/share/qosify-luci.sh`, and add
`files/etc/uci-defaults/99-qosify-luci`:

```
#!/bin/sh
sh /usr/share/qosify-luci.sh files
exit 0
```

This README used to put it in `files/root/`. Move it if you did that: sysupgrade restores the old
`/root/qosify-luci.sh` over the one in the new image, so the app never gets updated.

**SDK / buildroot:** put this repo at `package/luci-app-qosify/` and run
`make package/luci-app-qosify/compile`. The `Makefile` builds the package from the installer and
takes its version from `VERSION=`.

## OpenWrt package

`luci-app-qosify` is in [openwrt/luci](https://github.com/openwrt/luci/tree/master/applications/luci-app-qosify)
master and ships in snapshots. Master is installer 3.2.11 file for file, apart from the
installer's `?v=<VERSION>` stylesheet suffix. It is not in the 24.10 or 25.12 release branches.
Merged PRs: #8833, #9019, #9054, #9067, #9082, #9131, #9164, #9190.

Translations are done on Weblate and ship as
`luci-i18n-qosify-*` packages from the in-tree build; the installer is English only.

## Files

| Path | Purpose |
| --- | --- |
| `/etc/config/qosify` | qosify config — defaults, classes, interfaces, devices |
| `/etc/qosify/*.conf` | Classification rules |
| `/www/luci-static/resources/view/qosify/main.js` | The page |
| `/www/luci-static/resources/view/qosify/zip.js` | Browser ZIP writer and reader |
| `/www/luci-static/resources/view/qosify/qosify.css` | Its stylesheet |
| `/www/luci-static/resources/view/status/include/75_qosify.js` | The Status → Overview card |
| `/usr/share/luci/menu.d/luci-app-qosify.json` | Menu entry |
| `/usr/share/rpcd/acl.d/luci-app-qosify.json` | Access rights |
| `/usr/share/rpcd/ucode/qosify-files` | Config file RPC |
| `/usr/share/qosify-luci/` | Default configs and the cleanup helper |
| `/lib/upgrade/keep.d/luci-app-qosify` | Sysupgrade keep list (the package lists only `/etc/qosify`) |

## Credits

Built on [qosify](https://github.com/openwrt/qosify) by [@nbd168](https://github.com/nbd168). This
app is only a web interface: it does not change qosify, its init script or its defaults.

## License

MIT
