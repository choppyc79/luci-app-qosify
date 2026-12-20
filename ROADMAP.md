# luci-app-qosify roadmap

Features being looked at or planned for the app.

## Planned features

- **Several active rules files at once**
  - Today Make active loads one rules file only.
  - Add an on/off switch per file, so any mix of files can be active.
  - Switching edits `defaults` in `/etc/config/qosify` (add or remove the file path), then reloads qosify.
  - Show the current state per file and keep the one-file-at-a-time editor.
