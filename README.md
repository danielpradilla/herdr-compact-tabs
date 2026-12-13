# Herdr App: Compact tabs

Use 28 px rounded tabs with a selected background, subtle separators and full titles on hover. The + button opens the standard Herdr menu.

## Install

Use Herdr App 0.1.21 on macOS. Start the app once before installation.

```sh
git clone https://github.com/danielpradilla/herdr-compact-tabs.git
cd herdr-compact-tabs
sh install.sh
```

The installer uses `HERDR_APP_HOME` (default: `~/.config/herdr-app`). It stops if the destination exists. It does not change your layout or shortcuts.

The installer applies the changes to a copy of Herdr App 0.1.21’s `sheet-tabs` mod. It needs the Unix `patch` command.

In your personal layout, find the block with `"id": "tabs"`. Change only its `content.mod` from `sheet-tabs` to `compact-tabs`. Keep the other properties. Restore `sheet-tabs` to undo the change.

If you use the default layout, first run this command with Herdr App open:

```sh
herdr-app do layout.clone '{"name":"main","as":"custom"}'
```

Edit `layouts/custom.json` under your app home. Reuse that layout for other mods.
