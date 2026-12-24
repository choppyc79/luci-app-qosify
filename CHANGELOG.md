# Changelog

All notable changes to `luci-app-qosify`. Versions are the `VERSION=` constant in `qosify-luci.sh`.
PR numbers are on openwrt/luci.

## v3.3.2 — 2026-12-24

- **Counters**: The tables no longer draw a second rounded border inside their box in Footstrap.

## v3.3.1 — 2026-12-23

- **Live**: The text in the DNS cache box is no longer cut off at the left in Footstrap. The theme widens a box that has a
  drawing in it, for LuCI's own realtime graphs, and that pulled the text out of view.
- **Live**: The Drops heading in Queue delay and drops wraps when four boxes share a row, instead of ending in dots.

## v3.3.0 — 2026-12-23

Major release. It brings everything since 3.2.38 together; the entries for 3.2.39 to 3.2.58 below have the details.
The app itself is the same as 3.2.58.

- **New look**: Every section on every tab is the same framed box, and the card on Status → Overview matches.
- **Live**: A new tab with graphs of throughput, queue delay, drops and packets per class, and the share of each tin.
- **Counters**: Plain tables for tins, classes, codepoints and DNS entries.
- **Config** and **Rules**: More checks before a save, a broken config can be repaired from the app, and Revert
  replaces Clear.
- **Security**: Stricter checks on imported configs, and file, interface and device names are always shown as text.
- **Package** and **Installer**: Rules files are kept over a sysupgrade, and removing the package no longer waits
  30 seconds.

## v3.2.58 — 2026-12-22

- **Counters**: Reset counters is at the bottom right, in line with the buttons on Config and Rules.

## v3.2.57 — 2026-12-22

- **Material**: In dark mode the Live readout, and the heading and total rows that stay in view over a long list on Live
  and Counters, can be read again. They were white on white.
- **Live**: A missed reply from the router no longer clears the graphs, and a warning says when rpcd does not answer.
- **Live**: A reading that is missing, or a counter that was reset, is a gap in the line and a dash, not a drop to zero.
- **Live**: With interfaces on two CAKE modes, Queue delay and drops shows the full tin names.
- **Counters**: Show all under DNS Entries keeps the keyboard focus, and its row lines up with the table.

## v3.2.56 — 2026-12-22

- The Network menu entry, the page heading and the Status → Overview card now read QoSify, as qosify's own README
  spells it. Package, file, command and service names are unchanged.

## v3.2.55 — 2026-12-22

- **Live**: Queue delay and the class shares show as soon as the tab opens, and the graphs about two seconds later.
- **Live**: The graphs are kept while the page is open, so they are still there when you come back from another tab.
- **Live**: Boxes keep their normal size while they wait for data, with the message in the middle.

## v3.2.54 — 2026-12-22

- **Live**: Packets per class no longer shows its key above the graph. Hover over the graph, or tap it on a phone, for
  the class names and their rates. The readout stays inside its box and on a phone it stays up until the next tap.

## v3.2.53 — 2026-12-22

- **Live**: Share by tin and class is one list, with a shaded row per tin and bars for its classes, like the old
  Counters graph. Tins without class traffic are left out, and a long list scrolls in its box.
- **Live**: Queue delay and drops are in one box, with a smaller Packets per class graph beside it.

## v3.2.52 — 2026-12-22

- **Rules**: The rules file select and the tick box are in the Rules editor title bar. The tick box now reads Make
  active on save.

## v3.2.51 — 2026-12-22

- **Live**: Share by tin and class has a block per tin in a fixed place, with its three busiest classes. The rest open
  with +N more, so eight tins with many classes fit.
- **Counters**: The Measure select is gone, as the tables show packets and bytes. The share headings say what they go
  by: bytes, or packets where qosify counts no bytes.
- **Status**: The output no longer flashes on each refresh, and a text selection stays.

## v3.2.50 — 2026-12-22

- **Live**: A new Share by tin and class box shows each class's part of the packets as a bar under its tin. Classes
  appear with their first packet, so it grows with use.
- **Live**: Throughput by tin has the full width of the page, with the traffic donut, queue delay and drops under it.

## v3.2.49 — 2026-12-22

- **Layout**: Every section on every tab is the same box, with its title in a shaded bar and its buttons in a footer.
  Rows, labels, table headings, hints and pills have one size and spacing. The Status page card matches.
- **Counters**: Download and Upload are two boxes side by side with a total each, then classes beside codepoints. A
  list of more than ten rows, as with many classes, scrolls in its box and keeps its headings and total in view.
- **Counters**: On 24.10 and 25.12, where qosify counts no bytes, the figures on top show the downloaded and uploaded
  totals from CAKE. Measure and Reset counters are at the top.
- **Overview**: The quick settings hints sit at the end of each row, and only the CAKE options on More get a wide box.
  The Counters box has no heading row, and a small share is no longer shown as 0%.
- **Config** and **Rules**: Revert replaces Clear. It drops your edits and loads the saved file again. An empty config
  is no longer saved, as it stopped qosify, and a rules file without any rules asks first.
- **Live**: The current figures are beside the names in the title instead of at the ends of the lines.
- **Status**: Only the `qosify-status` output, fitted to its box.
- **Advanced**: Shorter notes and more room, with Maintenance and Defaults side by side.
- **Material**: Tables line up with their headings, and there is space under the tab bar.

## v3.2.48 — 2026-12-22

- **Counters**: Plain tables in boxes, without donuts and bars, under a strip with the total traffic, packets, DNS
  cache hit rate and map entries. Tins sit beside classes and now show CAKE's average delay. On a phone they stay tables.
- **Counters**: DNS Entries is at the bottom and shows the top 5. Show all opens the full list in a box that scrolls.
- **Live**: New look with a large throughput graph per tin, a donut of the traffic per tin, queue delay, drops, DNS
  cache hit rate and packets per class, for download or upload over 1, 5 or 10 minutes. It pauses in the background.

## v3.2.47 — 2026-12-22

- **Overview**: Every box has its title in a shaded bar inside the frame. Quick settings and its Save & Apply are one
  box, and the service buttons close the Files box. Rules files is a pill, amber when some files are not loaded.
- **Status page**: The qosify card has the same boxes, rows and pills as the Overview tab. The Open qosify link and the
  Service row that repeated Status are gone.
- **Layout**: Upload and Delete on Advanced stay in reach on a tablet, and Remove in Dynamic Entries is no longer cut
  off. Stacked labels, the Files columns and the syntax help line up in Footstrap and Material.

## v3.2.46 — 2026-12-22

- **Live**: A new tab after Counters draws, while it is open, the upload and download rate per CAKE tin, the
  packets per second per class and the drops per tin, with a 1, 5 or 15 minute window, Pause and a readout under
  the pointer. Nothing is stored; the graphs start empty each time the tab opens.
- **Overview**: Service, Rules, the interface, Counters and the quick settings are each in a framed box, like the
  Files table, with Save & Apply as the box's footer.

## v3.2.45 — 2026-12-22

- **Security**: The config check knows uci's short keywords (`o`, `l`, `c`), refuses a name shared by two section
  types or text after a `;`, and is not misled by a later empty value, so an imported config can no longer slip a
  shell command past it to qosify on 24.10 and 25.12.
- **Security**: A rules file's name is always shown as text, and the plugin refuses a name with a line break in it.
- **Security**: An interface or device name with markup in it is shown as text in the boxes on Overview and the
  Status page. Since 3.2.41 it could run as script when an imported config held one.
- **Security**: README and the ACL text say that write access to this app is close to root access on 24.10 and
  25.12. The ACL allows only the six init script actions the app uses.
- **Config**: A broken or missing `/etc/config/qosify` can be repaired from the app again: the file is written
  before pending uci changes are dropped. A config uci cannot read is refused before it is saved and is no longer
  shown as Valid. Quick Add refuses a name another section type already uses.
- **Config**: New warnings for timeouts that can freeze qosify, for numbers it cuts short, for overhead values `tc`
  refuses and for settings that mark nothing. Mode `diffserv` and timeout `-1` are no longer called wrong.
- **Quick settings**: They save to the section the form shows, ask first when the file changed on disk, keep the
  comments on the lines they write and no longer go blank when a call fails during a refresh.
- **Rules**: A warning names `dns:` patterns with capital letters, which qosify drops on every second reload, and
  rules with odd space characters. Quick Add writes such patterns in lower case. One failed poll no longer moves the
  editor to another file.
- **Rules**: Files up to 47 KB can be saved, uploaded and restored; larger ones get a clear message. Before, a save
  failed from about 24 KB. A very large file no longer makes rpcd exit.
- **Advanced**: A new rules file that the shipped `/etc/qosify/*.conf` loads is reported as active and qosify is
  reloaded. Make active works while several files are loaded and refreshes the Config editor. Every action reads the
  current file list first and says what was written when only the reload failed. Make active, Upload new rules file
  and Delete no longer start a stopped qosify. Restore skips files it does not take instead of refusing the ZIP.
- **Counters**: Port ranges over 7000 ports no longer drop qosify off ubus. Default TCP and UDP traffic is shown in
  the tin it really uses, and multiqueue CAKE says why it has no tins.
- **Service**: Stop also cleans a device the WAN has moved away from, which could break the router's DNS, and waits
  long enough for a qosify that hangs. An action no longer closes LuCI's login prompt.
- **Status page**: The card is not shown to a user without this app's permission or when qosify is not installed. It
  says so when only rules files outside `/etc/qosify` are loaded. With two sections of the same name, it and
  Overview show the rate of the one qosify uses.
- **Overview, Advanced**: The config reads Unknown instead of Missing when the file list gets no answer.
- **Themes**: Counters and Dynamic Entries are readable on a phone in Footstrap, Quick Add has labels in Material
  at every width, and the editors leave room for their buttons in Material and Footstrap's sidebar layout.
- **Package**: Removing the package no longer waits 30 seconds and its cleanup runs. Rules files are kept over a
  sysupgrade. A direct SDK build gets the right version.
- **Installer**: The browser loads the new page after an update on 24.10. `install` leaves a disabled qosify
  disabled, `feed` replaces an old key and keeps it over a sysupgrade, `uninstall` stops when qosify could not be
  removed and says what is left, and `migrate` repairs a package installed over a script install.

## v3.2.44 — 2026-12-22

- **Overview**: The boxes are a 2 x 2 grid, Service and Rules on top, the interface and a new **Counters**
  box underneath. Counters lists the busiest classes by packets with their share, and the DNS cache hits and
  misses, as far as the running qosify reports them. Rules gains the loaded files and the map entries.
- **Status page**: The qosify card shows Service, Rules and the wan interface as three boxes, and the active
  pill no longer stretches across its box.
- Ingress and egress show only **yes** when the interface has no config section to read a rate from.

## v3.2.43 — 2026-12-22

- **Config**: Clear sits next to Save & Apply, as on the Rules tab.

## v3.2.42 — 2026-12-22

- **Status page**: The active pill in the qosify card's interface box keeps its normal size instead of
  stretching across the box.

## v3.2.41 — 2026-12-22

- **Overview**: The Service table is now two boxes side by side, **Service** (status, uptime, autostart) and
  **Rules** (active rule set, shaping, init script), with each interface in its own box below them. The
  interface box spreads state, device, ingress and egress across the width, and ingress and egress show the
  set speed, for example `yes - 850mbit`. In the quick settings each hint sits under its field, and
  **Save & Apply** is a slim footer in the same place on every tab. The Files table has fixed columns, with
  the figures and dates right-aligned.
- **Status page**: The qosify card uses the same boxes, with a status pill and an **Open qosify** link, the
  loaded rules files, and the wan interface with its rates. Without a wan interface it lists every interface.

## v3.2.40 — 2026-12-22

- **Advanced**: The files table no longer draws its own border inside the section box, so there is one frame
  instead of two. The button bars and the file row buttons wrap on a phone instead of running off the card.

## v3.2.39 — 2026-12-22

- **Overview**: Only Save & Apply is a solid button now; Restart is neutral. The autostart button is named
  for its action, **Disable autostart** or **Enable autostart**. The quick settings tab **Advanced** is
  now **More**, the **QoS Enabled** hint is reworded, the Service table's label column is narrower, and
  the Init script row reads Available instead of showing the file path.
- **Advanced**: **Download all configs (.zip)** is a neutral button. Each file row's Download, Upload,
  Delete and Make active buttons say which file they act on, and the Active button stays readable.
  Maintenance and Defaults are one sentence with their button instead of a table.
- **Rules**: **Clear** is a plain button, no longer red.

## v3.2.38 — 2026-12-20

- **Installer**: On apk, `install` and `feed` print a note when the release's own feed carries
  `luci-app-qosify`, naming `apk add luci-app-qosify` as the way to use it. Nothing else changes.

## v3.2.37 — 2026-12-20

- **Advanced**: New **Restore from .zip…** button restores a **Download all configs (.zip)** backup. The config
  and the `00-defaults.conf` and `01-` to `05-` rules files in it replace the files of the same name, with the
  same checks as Upload & Apply, and qosify reloads once. Other rules files on the router are kept, and other
  files in the ZIP are left out with a warning. Nothing is written unless every file passes. A ZIP made again on
  Windows works too; each entry's size and CRC are checked.

## v3.2.36 — 2026-12-20

- **Installer**: New `feed stable` and `feed testing` commands set the early-access feed. They add the feed key
  if needed, keep a single feed line, so both feeds are never listed together, and install or upgrade the package
  from that feed. A script install is moved to the package as `migrate` does.
- **Installer**: `migrate` on apk installs `luci-app-qosify@qosify` when the early-access feed is set up, instead
  of the official package with the higher version number.

## v3.2.35 — 2026-12-19

- **Advanced**: Make active now also replaces an `option defaults` line, quoted names such as `config 'defaults'`,
  and the `defaults` of a second defaults section. Before, those kept the old glob and qosify still loaded every
  rules file.
- **Advanced**: Upload & Apply with both the config and `00-defaults.conf` keeps the rule set the uploaded config
  names. Only an upload of `00-defaults.conf` on its own makes it the only active file.
- **Service**: Start, Stop and Restart are judged by whether qosify is running afterwards, not by the init
  script's exit code. On 24.10 a start that worked could exit 1, show an error and skip the config push.

## v3.2.34 — 2026-12-19

- **Advanced**: Upload on a row now picks the file and shows it on that row (× removes it); Upload & Apply under
  the table sends every picked file at once, so the config and a rules file can go up together as before. All
  files are checked first, the config is written before the rules, and qosify reloads once. Upload new rules file
  still uploads straight away.

## v3.2.33 — 2026-12-19

- **Advanced**: Make active shows only on the rules files in `/etc/qosify`; the `/etc/config/qosify` row leaves an
  empty slot, so the Download, Upload and Delete buttons stay in line.

## v3.2.32 — 2026-12-19

- **Footstrap**: the Rules file select sits beside its label instead of at the far right of the box. Footstrap
  spreads a `.cbi-value` row with `justify-content: space-between` and adds a line under it, so the Rules editor
  and quick settings rows now set both explicitly.

## v3.2.31 — 2026-12-19

- **Docs**: the README says what happens when a rules file names a class that is not in the config: a warning,
  the file is still saved, and qosify skips the lines it cannot parse.

## v3.2.30 — 2026-12-19

- **Advanced and Rules**: uploading over the file open in the Rules editor reloads it there, so the editor no
  longer stays locked on a file that was replaced, and the upload warns before it discards unsaved edits.

## v3.2.29 — 2026-12-19

- **Advanced**: fix the Make active, Upload, Delete and Upload new rules file buttons always being greyed out.
  An enabled button was given `disabled="false"`, which the browser reads as disabled.

## v3.2.28 — 2026-12-19

- **Advanced**: Backup, Restore and Rules files become one Config and rules files table. Each row has fixed
  Make active, Download, Upload and Delete buttons, greyed out where they do not apply, and Download all configs
  (.zip) stays. Upload replaces that file in place; uploading `00-defaults.conf` also makes it the only active
  file. Upload new rules file asks for a free slot `01` to `05`, so extra files sort after `00-defaults.conf`
  and there are at most five. The rpcd plugin lets restore create or replace those slot names.

## v3.2.27 — 2026-12-19

- **Advanced**: uploading a rules file now makes `00-defaults.conf` the only active rule set, as Reset does,
  instead of leaving every `*.conf` loaded.

## v3.2.26 — 2026-12-19

- **Advanced**: a new Rules files section lists every file in `/etc/qosify` with Make active and Delete buttons.
  Make active points `list defaults` at that file; Delete removes the file after a confirmation. `00-defaults.conf`
  cannot be deleted, and deleting the only active file switches back to it first. The rpcd plugin gains a
  `delete` method, limited to rules files other than `00-defaults.conf`, and the write ACL lists it.

## v3.2.25 — 2026-12-19

- **Advanced**: Reset to defaults now loads only `00-defaults.conf`. It used to restore the template's
  `/etc/qosify/*.conf`, which left every other rules file active too. Other rules files stay on disk, not active.

## v3.2.24 — 2026-12-19

- **Package**: add an MIT `LICENSE` file and `PKG_LICENSE_FILES`, so the package carries its licence text.

## v3.2.23 — 2026-12-19

- **Security**: the write ACL no longer grants `rc.init`, which cannot be limited to one script. The app runs
  `/etc/init.d/qosify` through `file.exec`, granted for that path only.
- **Security**: a rules file name is shown as text on the Overview, not parsed as markup.
- **Save**: when the config is written but qosify cannot apply it, the message says so instead of
  "Save failed", and the editor keeps the saved text.
- **Clear configuration**: qosify is stopped and cleaned up before the file is emptied, so the qdiscs and
  the ifb devices are removed.
- **Overview**: a DNS dump that does not answer keeps the table instead of showing "No DNS entries.", and a
  Dynamic Entries refresh after an add or remove waits for the one in flight.
- **Config checks**: one shared test for a `config` line that allows indents and tabs; `disabled` is read the
  way `config_get_bool` reads it, in lower case only; a class and an alias can no longer share a name, and
  `tcp_default` and `udp_default` are refused.
- **Translations**: tin names and the Counters and Dynamic Entries table headers go through `_()`.
- **Style**: the Rules editor selects get their `--qos-ctl` height.
- **Installer**: `migrate` removes a half-registered package, restores the script install and exits non-zero
  when the package install fails.
- **Package and CI**: the Makefile finds `qosify-luci.sh` next to itself; the feed build is skipped without a
  signing key; publishing runs one job at a time and only from main or dev; lint uses `npm ci`.

## v3.2.22 — 2026-12-19

- **Rules**: the Rules file select opens on the active rule set, so it matches the Overview instead of
  starting on `00-defaults.conf`.

## v3.2.21 — 2026-12-19

- **Rules**: a new box under the Rules file select, ticked by default, makes the file you save the active rule set.
  Save & Apply then points `list defaults` in `/etc/config/qosify` at that one file, so qosify loads only it
  instead of every `*.conf`. A file name with a space is written with `?` in its place, because qosify.init
  splits the list on whitespace.
- **Overview**: the Service table has an Active rule set row, and the Files table reads Active or Not active.
  The Entries column now counts rules for every file, not only ones opened in the editor.

## v3.2.20 — 2026-12-19

- **Rules**: the Rules editor sits in a box like Quick Add and Dynamic Entries, with the Rules file select on one line
  beside its label, a textarea drawn with the theme's border and background, and the buttons on the right.

## v3.2.19 — 2026-12-19

- Edit existing rule files from `/etc/qosify` with per-file drafts and overwrite checks.
- Download the saved UCI config and all rule files together as a ZIP.
- Restrict access to config files through a dedicated rpcd plugin.

## v3.2.18 — 2026-12-19

- The button bars that close the quick settings, Config, Rules and Advanced cards take equal padding above and
  below, so Save & Apply no longer sits at the foot of Bootstrap's filled bar. 3.2.16 had zeroed the bottom padding

## v3.2.17 — 2026-12-18

- **Overview and Advanced**: table headers have the same cell padding as the rows, so column titles no longer
  sit against the box edge and line up with their columns

## v3.2.16 — 2026-12-18

- **Overview and Advanced**: the Service, Files, Backup, Restore, Maintenance and Defaults tables use the theme's
  font, not monospace, with file paths left in monospace; Files and the Advanced tables get a boxed, tinted
  header row and a row highlight like the Counters tables; the Service label column is 22% wide, not 33%
- The blank band under the buttons that close the quick settings, Config, Rules and Advanced cards is gone

## v3.2.15 — 2026-12-18

- **Counters**: the Measure select (bytes or packets) moved from above the page into the Traffic by CAKE Tin
  title, at the right

## v3.2.14 — 2026-12-18

- **Counters → Traffic by Class**: set in the theme's own font like the Tin tables, not the monospace chip
  around class names; the bars take 42% of the row instead of everything the figures leave, are thinner,
  and each tin opens with a stripe in its colour that runs, fainter, down its classes; tin totals are
  bold and shares step back

## v3.2.13 — 2026-12-18

- **Package feed**: signed apk (25.12 and snapshots) and ipk (24.10 and older) feeds are built by GitHub Actions
  and published to GitHub Pages. `main` feeds `stable`, `dev` feeds `testing`. The README has the install steps,
  including the `@qosify` tag apk needs to prefer this feed over the official one
- Package Makefile: `Build/Compile` no longer relies on a shell variable that 24.10 expanded away; `PKG_RELEASE` 3
- `dns_q:` hint text says qosify accepts it (upstream qosify already does), not just the fork

## v3.2.12 — 2026-12-18

- **Quick Add** offers `dns_q:` and `dns_q:/<regex>`, the mapping prefix choppyc79/qosify accepts besides `dns:` and
  `dns_c:`

## v3.2.11 — 2026-11-06

`dev` 3.2.7–3.2.11 merged into main on 2026-11-07. The package changes went upstream in #9190,
merged 2026-11-07.

- **Status → Overview** card: Not Running, Disabled and inactive are red on bootstrap and OpenWrt
  2020 too, which have no `.label.danger`; the card carries the app's own rule from `qosify.css`.
  Footstrap drops the row lines of two-column tables on this page, so the card draws its own there,
  in the theme's border colour; on bootstrap the lines are unchanged

## v3.2.10 — 2026-11-06

- **Status → Overview** card drops the Shaping row; the interface rows already show what is
  shaping

## v3.2.9 — 2026-11-06

- **Status → Overview** card cut down to a snapshot in the Overview tab's own rows and words:
  Status, Uptime, Autostart, Shaping, and a row per interface or device with its device and its
  ingress and egress rate (*unlimited* with no bandwidth set, *no* for a direction that is not
  shaped). The per-class bars and their `get_stats` call are gone. Autostart comes from `rc list`
  with `skip_running_check`, and the uptime from `/proc/<pid>/stat` and `/proc/uptime`, read once
  per qosify start. Still three ubus calls a refresh, no forks and nothing new in the ACL

## v3.2.8 — 2026-11-06

- **Status → Overview** gets a qosify card (`view/status/include/75_qosify.js`): the service
  status as the Overview tab words it, a row per interface or device with its device, shaping
  state and upload and download rate, and a bar per class with its share of what qosify has
  classified, busiest first (bytes on snapshots, packets on 24.10 and 25.12). Each refresh is
  three ubus calls the ACL already grants, with no forks. The installer writes it, lists it for
  sysupgrade and removes it on uninstall and migrate; the `Makefile` packages it

## v3.2.7 — 2026-11-06

OpenWrt master moved to qosify `143d71d` on 2026-11-03.

- Quick settings, the Config save and Restore take only letters, digits, spaces, dots,
  underscores and hyphens in bandwidth, `mode`, the CAKE options and the overhead keys, and page
  load warns about any other character already in the file. From `143d71d` qosify drops such a
  value, so CAKE ran unlimited or without its options, or `mode` fell back to `diffserv4`;
  quick settings let `:` and tabs through, and the Config save and Restore stopped only shell
  metacharacters. One rule for every build: no tc rate or CAKE keyword needs another character
- Comment: master pins qosify `143d71d`, which includes `b3ee50e`

## v3.2.6 — 2026-11-06

`dev` 3.2.6 merged into main. The stylesheet fix went upstream in #9190.

- **Traffic by Class** under Footstrap's top layout (its default), or in a narrow window, drew
  its column titles a top bar's height down, over the first rows, leaving a blank band above.
  Footstrap pins a data table's titles under its top bar as the page scrolls, but the box
  clips, so they pinned to the box instead. They now stay in place; other themes are unchanged

## v3.2.5 — 2026-11-04

`dev` 3.1.0–3.2.5 merged into main. The package changes (3.1.0, 3.1.2, 3.2.0–3.2.5) went upstream
in #9190; 3.1.1 is installer only.

- **Traffic by Class** goes back to the 3.2.3 layout, a row per tin with its total and its
  classes under it, busiest first, and lists only tins and classes with traffic: the "No
  traffic" lines are gone, and so are 3.2.4's prio and bulk flow lines. Until a class has
  traffic it reads "No class traffic yet." A class with `dscp_prio` or `dscp_bulk` is counted
  in full under its own tin, as in 3.2.3; Traffic by DSCP shows where those flows leave

## v3.2.4 — 2026-11-03

Found testing 3.2.3 on a snapshot.

- **Traffic by Class** no longer puts all of a class in one tin. qosify counts a class once,
  where it first matches, before flow detection moves a flow to `dscp_prio` or `dscp_bulk`,
  so a class whose prio flows leave as AF21 under diffserv8 never showed Tin 4, and the tin
  totals were not where the traffic went. Tins are now headings without a total. A class row
  lists its prio and bulk codepoints, and each other tin they reach gets a "Prio flows" or
  "Bulk flows" line naming the class; a class whose ingress codepoint lands in another tin
  gets a "Download (ingress)" line there. Only a class's own `prio_max_avg_pkt_len` and
  `bulk_trigger_pps` count: qosify never applies the ones under `defaults`

## v3.2.3 — 2026-11-03

- **Traffic by Class** under one CAKE mode lists the classes under their tin instead of
  stacking them in one bar: a row per tin with its total, then a row per class with traffic,
  busiest first, with its codepoint, a bar against the busiest class, its figure and share.
  Classes without traffic share one line under their tin, so classes in a tin no longer have
  to be told apart by shades of its colour. On a phone the bars are left out and a long class
  name wraps

## v3.2.2 — 2026-11-03

- **Traffic by CAKE Tin** moves the column titles into each box's banner, beside Upload
  (egress) or Download (ingress) and lined up over their columns, so the table has no title
  row of its own. In a narrow box the banner wraps with the titles over the table, and the
  donut sits below the table rather than above it
- The **Traffic by Class** note on 24.10 and 25.12 now reads "qosify reports packets only per
  class."

## v3.2.1 — 2026-11-03

Found testing 3.2.0 on 25.12.6.

- **Traffic by Class** says why it stays in packets with **Measure** on Bytes: qosify on 24.10
  and 25.12 reports packets only per class, so a note under the bars says so; it is hidden on
  snapshots and with Packets picked

## v3.2.0 — 2026-11-03

Counters tab laid out again. Every figure is still one that `get_stats` or `qosify-status`
reports, and a refresh makes the same calls as before.

- **Traffic by CAKE Tin** moves to the top as a donut per direction, upload (egress) and
  download (ingress), with the total inside and each tin's figure, share and drops beside it;
  ECN marks stay the row tooltip. The two directions are no longer added together; qdiscs of
  one direction running the same mode still are
- **Traffic by Class** stacks the classes by the CAKE tin their codepoint lands in: a bar per
  tin, linear rather than cube-root, with a segment per class and each class's codepoint and
  figure under it. With interfaces in different modes it keeps a bar per class. The `get_stats`
  box becomes one line under it
- **DNS Entries** gains a bar per entry, lists the most traffic first (file entries still before
  ones added over ubus) and moves above **Traffic by DSCP**
- A **Measure** select picks bytes or packets for the donuts, bars and shares. 24.10 and 25.12
  report class packets only, so the class bars stay in packets there

## v3.1.2 — 2026-10-31

Second audit, run against the app in a mocked LuCI runtime.

- Config and Rules editors refuse to save over a file they never loaded. When rpcd cannot read
  it (the rules file is over its 256 KiB read limit, or the read fails) the editor comes up
  empty, and a Quick Add followed by Save & Apply replaced the whole file. The rules file gets
  the "could not be read" notice the config already had, and both saves stop with the
  existing "refusing to overwrite it" message
- Overview refresh survives a missing `/etc/config/qosify`. `uci.load()` rejects there, so every
  poll raised an unhandled rejection, the service table stopped updating, and a Start or Stop
  that worked was reported as "Service action failed"

## v3.1.1 — 2026-10-31

Audit report fixes, installer only.

- Installer: a heredoc write that fails (full overlay) stops the install with an error instead
  of ending with `[OK]` and a truncated `main.js`
- Sysupgrade keep list carries `/etc/qosify` instead of `00-defaults.conf` alone, so every
  mapping file the defaults list loads survives an upgrade (sysupgrade expands a directory
  with `find`)

## v3.1.0 — 2026-10-31

Fidelity audit against qosify `b3ee50e` (master) and `1501e09` (24.10, 25.12), `qosify.init`
and iproute2: every UCI option, ubus method and reply field checked against the sources. Two
corrections came out of it; nothing in the app was found without daemon backing.

- Rate check no longer takes `unlimited`: qosify passes a set bandwidth to tc as
  `bandwidth <value>` and `get_rate64()` refuses the word, so no qdisc was created. The warning
  says to leave the field empty, which is what runs CAKE unlimited
- Counters: **Traffic by DSCP** lists a value no codepoint names, which `get_stats` keys as
  `0x%02x`, instead of dropping it from the rows, the total and the shares

## v3.0.43 — 2026-10-29

`dev` 3.0.41–3.0.43 merged into main. The package changes went upstream in #9164, merged 2026-10-29.

- Class names in the DSCP dropdowns and the section name in the quick settings heading render
  as text, like every other config value
- Quick settings: Save refuses a section where an edited option shares its line with another
  statement (`;`) or has a value that runs onto the next line, instead of mangling it
- Rules hint lists `dns_q:`, which qosify loads like `dns:`
- Rate check takes tc's `tibit`/`TiBps` units
- Comment: master pins qosify `b3ee50e`, not `beeb87e`
- Quick settings: the two tc-rate warnings drop a stray `.format()`
- README: install notes give the `dev` URL only
- Quick settings: **Multiqueue CAKE** is hidden when the section's device (a `config interface`'s
  `l3_device`) has one tx and one rx queue, where qosify uses plain cake, e.g. `pppoe-wan`; Save
  warns if it is set there. ACL read: `network.interface status`, `file list`,
  `/sys/class/net/*/queues`

## v3.0.40 — 2026-10-29

#9164 review fix.

- Quick settings: an unchecked **Multiqueue CAKE** saves `option multiqueue '0'`, like `nat`,
  `host_isolate` and `autorate_ingress`, instead of removing the option

## v3.0.39 — 2026-10-27

dev 3.0.38 merged into main, plus the fixes below. The package changes went upstream as #9164.

- Values from the config, the rules file and qosify replies render as text, not innerHTML
  (notifications, table cells, badges, option labels, dynamic and DNS entries, dialogs)
- Editors: the textarea is filled as text, so a save no longer decodes `&amp;` and the like
- Quick settings: quoted option names (`'bandwidth_up'`) are replaced instead of duplicated
- Template: `option multiqueue 0`, as the qosify package ships
- Installer: `migrate` returns early when luci-app-qosify is already a package; rpcd is
  reloaded instead of restarted, so nobody is logged out

## v3.0.38 — 2026-10-17

main 3.0.36 plus support for qosify `b3ee50e` (openwrt/openwrt#25696).

- Quick settings, Quick Add and lint: `multiqueue` (`cake_mq`), shown only when
  `/etc/init.d/qosify` passes it; ACL read grant for that file
- Rules: port 65535 accepted where `qosify.init` passes `multiqueue` (same qosify bump)
- Reference: `+` noted as working only from qosify `c698349`
- Counters: Traffic by CAKE Tin also reads `cake_mq` root qdiscs
- Cleanup helper: long-name ifb (`ifb-` + first two and last nine characters); ingress prefs
  kept at 272–277, the six qosify itself clears

## v3.0.36 — 2026-10-13

#9131 review fixes.

- Quick settings: the enable row is labelled **QoS Enabled** again, and the bandwidth hints say
  "same format as tc" again
- CSS: the two `#qos-qs-sect .cbi-value` blocks merged into one

## v3.0.35 — 2026-10-13

3.0.19–3.0.35 from `dev`. The multiqueue (`cake_mq`) and matching cleanup parts are held on
`dev`.

- Config/Restore refuse shell metacharacters in `overhead`, `overhead_encap` and `overhead_mpu`
  too (qosify runs them through `sh -c`), and `#*?[]~`
- Counters count qosify's `tcp_default`/`udp_default` unless the default names a class
- Lint: names over 15 characters or quoted, more than 16 classes, invalid `mode`, rates, overhead
  or `overhead_vlan` values, non-numeric integer keys
- Rules: **Dynamic Entries** fold — `ubus call qosify add`/`remove` with a timeout, live `user`
  entries from `dump`; write ACL grants `add` and `remove`
- Counters: **Traffic by DSCP** (codepoints only) and **Reset counters** from `get_stats`
- Overview: quick settings laid out like the Service table, every tab the height of the tallest,
  no line above a tab's first row; one cell padding for every box and table

## v3.0.18 — 2026-09-28

3.0.12–3.0.18 went upstream as #9082, merged 2026-09-30.

- Advanced: `sect()` copies its attributes instead of writing the class back into them, so the
  shared box class no longer repeats across Backup, Restore, Maintenance and Defaults
- `qosify.css`: the box comment names every Advanced section

## v3.0.17 — 2026-09-28

- Overview: the "Invalid CAKE options can stop qosify starting." note is dropped from the quick
  settings Advanced tab

## v3.0.16 — 2026-09-28

- Advanced: Check Devices sits on the right like the other section buttons
- Overview: quick settings rows are shallower (theme `.cbi-value` bottom margin dropped, padding
  tightened)

## v3.0.15 — 2026-09-28

- Config and Rules: Quick Add and Reference boxes fill the row again and are only slightly deeper
  than their heading; the theme's `h3` line-height no longer sets their depth

## v3.0.14 — 2026-09-28

- Advanced: Backup, Restore, Maintenance and Defaults share one layout — box, smaller heading,
  description, table with the theme's header row, buttons on the right. The Defaults table lists
  the two files Reset replaces
- Config and Rules: a closed fold shrinks to its heading, an open one takes the full row

## v3.0.13 — 2026-09-28

- Advanced: Maintenance and Defaults get the Quick Add box and smaller heading

## v3.0.12 — 2026-09-28

- Config and Rules: each Quick Add and Reference fold sits in its own box, drawn like the quick
  settings and Counters boxes, with a heading sized to the app instead of the theme's full `h3`

## v3.0.11 — 2026-09-25

Second round of #9067 review fixes.

- The config check reads statement by statement as libuci does: a `config` after an unquoted `;`
  opens a new section, so `option foo 1; config interface wan` is no longer read into the section
  before it
- A backslash outside single quotes, a line continuation or an unclosed quote blocks the Config
  save and Restore upload (libuci unescapes keywords, keys and headers too). Adjacent quoted and
  bare parts are joined as libuci joins them

## v3.0.10 — 2026-09-25

First round of #9067 review fixes.

- `bandwidth*`, `mode` and the CAKE `*options` are cut at an unquoted `#` and split at an unquoted
  `;` as uci does, and a value that is not one plain or fully quoted string blocks the save and
  upload, so `option mode x'$(id) y'` is caught
- NQB detection comment corrected: OpenWrt went from qosify `1501e09` straight to `beeb87e`

## v3.0.9 — 2026-09-24

3.0.6–3.0.9 went upstream as #9067 (four commits, with the 3.0.10–3.0.11 review fixes), merged
2026-09-27.

- Start, Restart and a save or Restore that starts qosify wait for its ubus object and send
  `reload`: on 25.12 and master `qosify.init` only pushes the config from `service_running()`.
  `install` and `reset` do the same
- Cleanup only deletes the root qdisc and qosify's filters (prefs 272–277) while qosify's bpf
  classifier is still attached, and `clsact` only once no filters are left, so it no longer takes
  SQM's qdisc on the same device
- Shell metacharacters in `bandwidth*`, `mode` and the CAKE `*options` block the Config save and
  Restore upload instead of only warning; Quick Settings checks bandwidth too
- `install`, `files`, `uninstall` and `reset` stop when `luci-app-qosify` is installed as a package

## v3.0.8 — 2026-09-22

- Package `prerm` starts a background copy of the cleanup helper that waits up to 30 s for qosify
  to exit, then removes the `clsact` and `ifb-dns` qosify's own stop leaves behind. Nothing is
  touched if qosify stays installed and running
- `uninstall` waits for qosify to exit instead of `sleep 1`; `cleanup wait` reads the device
  names before waiting

## v3.0.7 — 2026-09-21

- Rules Quick Add: the IPv4/IPv6 `match` labels were blank and `tcp:<port>[-<endport>]` and the
  other syntax labels cut short, because `E()` parsed `<ipaddr>` as a tag. Same fix in the
  Reference syntax table and the `overhead`/`overhead_mpu` descriptions

## v3.0.6 — 2026-09-21

### Fixed

- A bad `dscp_prio`, `dscp_bulk` or `dscp_icmp` in `config defaults` blocks the save and upload
  (qosify rejects the whole `config` call); bad class values and `dscp_default_*` are warned
- Rules save, Restore and Quick Add warn on lines qosify skips silently: ports outside 1–65534 or
  reversed, CIDR, `%zone`, malformed addresses, a third field
- NQB is offered only when the running qosify has it (`1501e09` does not)
- Restore turns CRLF into LF; Quick Settings reads a CRLF config without duplicating options
- Warning when `/etc/qosify/00-defaults.conf` is not matched by `list defaults`
- Quick Settings shows an inherited `bandwidth` as the placeholder and no longer warns it unset
- The 1023-byte line check counts the raw line, comment included, as `fgets` does
- Cleanup also deletes `ifb-dns` once qosify has exited

### Changed

- Quick Add `timeout` placeholder is qosify's default, 3600; Quick Add controls get `aria-label`s
- Quick Settings reuses the option descriptions (7 fewer strings)
- `qosify` template matches openwrt's `qosify.conf` byte for byte; stray `option:null` key removed
- `install` no longer reloads qosify after restarting it (put back in 3.0.9)

## v3.0.5 — 2026-09-21

- `qosify.css` no longer redraws `.cbi-section` as its own box with a grey title strip; the theme
  draws sections, their `h3` and page actions (fixes the Footstrap card). Folds keep only their
  marker and cursor

## v3.0.4 — 2026-09-21

#9046 review fixes.

- A save whose `service.list` goes unanswered restarts qosify through `rc init` instead of
  failing; only the start branch still fails, and it tells an unanswered poll from a timeout
- The "rpcd is not answering" note also shows when only `qosify status` is unanswered, on the
  first Overview row that reads Unknown

## v3.0.3 — 2026-09-20

- A class with only `ingress` or `egress` set prints both sides, `-` for the unset one, whenever
  they differ

## v3.0.2 — 2026-09-20

- `qosify.css` is the in-tree sheet byte for byte (expanded form); no rule changed

## v3.0.1 — 2026-09-20

Resync with the #9046–#9054 series, review fixes included.

### Fixed

- An unanswered `service.list` no longer reads as stopped: Start, Restart and Save say rpcd is not
  answering, and Stop and Config Clear skip the cleanup helper
- Each Overview fact goes Unknown only with the call it comes from; QoS Enabled shows Disabled
  from UCI even while the state is unknown
- Saving with qosify stopped says it is not shaping, not "could not be checked"
- `reload`, `check_devices`, `get_stats` and `dump` are declared `reject: true`, so a failed call
  is reported rather than read as success or an empty table
- Counters: the get_stats box is hidden when the reply has none of its fields (always on
  `1501e09`); a failed call says "get_stats did not answer."; a tick overlapping the tab-open
  fetch is dropped, and the Status in-flight guard is back
- DNS Entries always prints hits / packets / bytes
- Uptime advances on `performance.now()`, so a clock step no longer skews it
- Service bar keeps its order on Bootstrap
- Autostart is labelled Enabled / Disabled / Unknown and its click acts on the last refresh
- The QoS Enabled label toggles its checkbox again
- `ingress %s, egress %s` and `(alias)` are translatable again

### Changed

- Overhead tab order: preset, Manual, Encapsulation, MPU, VLAN tags
- Page description and plain `cbi-map` restored; the Files table gets an `h3` title

## v3.0.0 — 2026-09-19

First 3.x release, on top of v2.9.11. Same UCI keys, ubus calls and file paths; no config changes
needed.

- Page rebuilt on stock LuCI markup (`div.cbi-section` with `h3`, `.table`, `.label`,
  `.cbi-value`, `.cbi-section-table`, `.cbi-progressbar`); the `qos-*` classes are gone and
  `qosify.css` uses the theme's variables, including the class and tin colours in light and dark
- Six tabs: Overview, Config, Rules, Status, Counters, Advanced; page title lowercase `qosify`.
  The page description and plain `cbi-map` were dropped here and restored in 3.0.1
- Stylesheet link carries `?v=<VERSION>` (installer only)
- Overview: one Service section — status (green shaping, amber idle, red stopped), uptime from
  `/proc/<pid>/stat`, autostart, shaping count, `/etc/init.d/qosify` and the per-interface rows
  moved from Status. The service bar (Autostart, Start, Restart, Reload, Reload Rules, Stop) sits
  at the bottom of Overview only
- New **Reload Rules** (`ubus call qosify reload`) and, on Advanced, **Check Devices**
  (`ubus call qosify check_devices`)
- Files: one table listing both config files
- Quick settings in four tabs (Basic, Shaping, Overhead, Advanced) with plain labels and
  qosify-worded hints. Manual and Encapsulation overhead show only under `overhead_type manual`.
  Unset `mode` selects `diffserv4`, the daemon's default (`interface.c`), and a save writes it.
  The form writes `overhead_mpu`, `overhead_vlan` and `overhead_encap`; `overhead` may be negative
- New **Counters** tab: Traffic by Class (`get_stats`), Traffic by CAKE Tin (`qosify-status`),
  and DNS Entries (`dump`), shown only when `get_stats` has a `dns` table (`beeb87e`). Cleared
  while qosify is stopped
- Config Quick Add in three folds plus a Reference fold; Rules Quick Add one folding row; fold
  state kept for the session; editors sized to the window and resizable both ways
- Status tab shows only the `qosify-status` output
- Advanced: Backup and Restore split, with LuCI Choose file buttons; Maintenance; Defaults
- Service state is tri-state: `rc.list`, `service.list` and `qosify.status` are declared
  `reject: true`, and an unanswered call shows amber **Unknown** instead of stopped
- Overview, Status and Counters poll at `luci.main.pollinterval` instead of a fixed 10 s
- ACL: read gains `qosify` `get_stats`/`dump`, `/proc/uptime` and `/proc/[0-9]*/stat`; write gains
  `qosify` `reload`/`check_devices`
- Feed `Makefile` postinst/postrm reload rpcd as `luci.mk` does; README gains the OpenWrt package
  section and `migrate`

## v2.9.11 — 2026-09-15

- #9019 review: comment fixes only (ubus call counts, cleanup helper's ifb comment)

## v2.9.10 — 2026-09-15

- Feed `Makefile`: `PKG_MAINTAINER` in `Name <email>` form

## v2.9.9 — 2026-09-15

- Feed `Makefile`: `PKG_LICENSE` corrected to MIT; `Build/Compile` indented with tabs only

## v2.9.8 — 2026-09-15

- Feed `Makefile` installs `qosify.css`; it was missing from feed and ImageBuilder builds
- `uninstall` no longer removes every `ifb-*` device when the cleanup helper is missing

## v2.9.7 — 2026-09-15

- Cleanup skips `disabled 1` sections, as `qosify.init` does; on the shipped config a Stop could
  remove an SQM qdisc on `wan`
- Cleanup no longer sweeps every `ifb-*`; only the ifb qosify derives from each enabled section,
  even when its parent has gone

## v2.9.6 — 2026-09-11

- Status tab back on a fixed 10 s tick (2.9.3 doubled the `qosify-status` forks)
- Dead `.qos-pre` sizing removed

## v2.9.5 — 2026-09-11

- Config and Rules editors fill the window (min 320px, vertical resize)

## v2.9.4 — 2026-09-11

- `qosify-status` box fills the page (min 320px, vertical resize)

## v2.9.3 — 2026-09-11

- Status tab polls at `LuCI.env.pollinterval` instead of 10 s (reverted in 2.9.6)

## v2.9.2 — 2026-09-11

- Status tab fetches as soon as it opens and shows "Reading tc output..." until the fork returns
- The interface summary paints before the `qosify-status` fork finishes; overlapping refreshes
  are dropped
- The output is patched in place, so the scroll position survives a tick; long `tc` lines scroll
  instead of wrapping

## v2.9.1 — 2026-09-11

#9019 review fixes.

- Saving an emptied Config editor goes through the freshness check and is refused if the file
  never loaded; it only runs the cleanup helper once qosify is confirmed stopped
- Cleanup helper lock is an `flock` instead of a mkdir lock that rpcd's SIGKILL left behind

## v2.9.0 — 2026-09-10

- Service control uses the `rc` ubus namespace: `luci.setInitAction` was removed from `luci-base`
  and every button silently did nothing. Start and stop wait for the state change and report
  failure; cleanup runs only once qosify is confirmed stopped
- Data safety: a failed config read aborts a Quick Settings save instead of replacing the file;
  editors prompt before overwriting a file changed on disk; saving one file keeps unsaved edits
  in the other; Reset names the file that failed; downloads no longer hand out an empty file
- Daemon semantics: booleans linted as qosify reads them (`option nat 'true'` is off); config
  headers with `#` or `;` recognised; every shell metacharacter flagged in options; raw DSCP read
  as `strtoul` base 0; single-field rule lines reported as skipped; lines over 1023 characters
  rejected; hex ports and IPv4-mapped IPv6 accepted; bandwidth accepts `unlimited` and `tc`
  suffixes and warns rather than blocks
- LuCI conformance: read-only page for read-only sessions; `ui.showModal`/`ui.addNotification`
  instead of `confirm()`/`alert()`; no `innerHTML`; `ui.tabs.initTabGroup`; styles moved to
  `qosify.css` and follow the theme; every string through `_()`
- Performance: no forks on page load or Overview tick; the poll no longer re-reads both files and
  patches in place; saves `reload` instead of `restart`; Status ticks at 10 s
- Cleanup helper: no hardcoded `pppoe-wan`/`br-lan`; sections read with `config_foreach` and
  `network_get_device`; ifb named as qosify names it; lock against overlapping runs
- Package: `+luci-base` dependency; ACL rebuilt with `exec` in write and `rc.list`, `rc.init`,
  `qosify.status` added

## v2.8.8 — 2026-08-02

- Merged into openwrt/luci master (#8833)
- New `migrate` command: swaps the script install for the package, keeping both config files, and
  falls back to the script install if the package is not in the feeds

## v2.8.7 — 2026-08-02

- Device sections no longer prefill the name; Quick Settings shows a Device Name row marked
  required, since qosify skips a section with no name

## v2.8.6 — 2026-08-01

- Fixed an undefined `qv()` that broke Quick Settings rendering
- Class label and description helpers translated; save validates the interface/device name

## v2.8.3 – v2.8.5 — 2026-07-31

Checked against `qosify.init` and the daemon sources.

- `alias` sections treated as classes (`qosify.init` runs `add_class` over both)
- Port ceiling 65534 (`qosify_map_set_port` rejects 65535); no IPv6 `%zone`; `#` blocked in DNS
  patterns
- Rule lint accepts hex DSCP and flags values ≥ 64
- Quick Add Config `dscp_*` dropdowns rebuilt when classes refresh
- ACL: `exec` and `luci setInitAction` moved to the write group

## v2.8.2 — 2026-07-31

- Config lint flags keys qosify drops: missing `name`, `nat` without `host_isolate`,
  `overhead`/`overhead_encap` without `overhead_type manual`, both directions off, no bandwidth
- Rule targets checked against the defined classes; Quick Settings validated before save
- Config Reference covers every stanza type and qosify's defaults
- Quick Add Rule gains the `+` "only if unset" toggle; Quick Add Config refuses duplicates
- Post-save check reports applied, applied with QoS disabled, or saved but not shaping

## v2.5.6 – v2.5.7 — 2026-07-31

- Version constant dropped from the view; the installer holds it

## v2.5.5 — 2026-07-16

- All strings wrapped for LuCI i18n; submitted to openwrt/luci. No functional changes

## v2.5.4 — 2026-07-16

- New `files` mode: app files only, no package or service operations (ImageBuilder / uci-defaults)

## v2.5.1 – v2.5.3 — 2026-06-11

- Save & Apply restarts qosify; cleanup helper removes CAKE qdiscs and IFBs on stop and clear
- keep.d covers all app files; LuCI caches cleared on install and uninstall
- `overhead_type` defaults to none; BusyBox-safe IFB matching

## v2.5.0 — 2026-06-10

- Saves reload in place; status via ubus, so the UI no longer hangs with qosify stopped
- ACL fixed for non-root users; Quick Settings keeps manual overhead, decimal bandwidth and
  unknown values
- `besteffort` and `precedence` modes added; styling follows the LuCI theme

## v2.4.1 – v2.4.3 — 2026-06-05

- On-device fixes; the v2.4.0 firstboot self-heal hook rolled back to keep.d plus installer copy

## v2.4.0 — 2026-05-31

- `manual` and `docsis` overhead types; separate overhead bytes and MPU fields
- Class detection covers `alias`; rules validated before save; false "not shaping" warning fixed

## v2.3.3 — 2026-05-27

- VA and DF codepoints; inline `#` comments handled; Quick Add rejects CIDR
- Sysupgrade keeps configs and installer

## v2.3.2 — 2026-04-29

- Rewritten as a JavaScript LuCI app — no Lua or luci-compat; standard LuCI APIs; poll refresh

## v2.2 — 2026-04-17

- 25.12 support (lua + luci-compat); amber "running but not shaping"; post-save shaping check

## v2.1 — 2026-04-14

- Quick Add Config and Rule forms; Config Reference panel; corrected CAKE overhead keywords

## v2.0 — 2026-04-13

- Quick Settings form, Active indicator, config validation, backup downloads

## v1.4 — 2026-04-12

- Upload validation; active tab kept after save

## v1.3 — 2026-04-12

- Single controller and template; client-side tabs; status auto-refresh

## v1.2 — 2026-04-12

- Session fix after install/uninstall; better uninstall cleanup

## v1.1 — 2026-04-11

- Tab renames; version shown on Overview

## v1.0 — 2026-04-11

- Initial release: single-script installer, five tabs, QoS disabled on first run
