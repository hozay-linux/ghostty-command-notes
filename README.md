# Ghostty Command Notes

A small floating command list for Ghostty on Hyprland. The list is shared
between workspaces; refresh an open panel with `r` to see changes made elsewhere.

## Setup

Requires Ghostty, Bash, Python 3, and Hyprland 0.57 or newer with Lua
configuration. Clone this repository to `~/ghostty-command-notes`, or adjust
the paths below for your checkout.

Add these lines to `~/.config/hypr/hyprland.lua`, removing any existing
command-notes window rule or close handler first:

```lua
local commandNotes = os.getenv("HOME") .. "/ghostty-command-notes/bin/command-notes"
require(os.getenv("HOME") .. "/ghostty-command-notes/hyprland/command-notes.lua")
hl.bind("SUPER + N", hl.dsp.exec_cmd(commandNotes .. " panel"))
```

Add this to `~/.bashrc` to open a panel automatically for Ghostty Bash shells:

```bash
if [[ -n ${GHOSTTY_RESOURCES_DIR:-} && ${COMMAND_NOTES_PANEL:-0} != 1 ]]; then
    "$HOME/ghostty-command-notes/bin/command-notes" ensure-panel >/dev/null 2>&1 &
fi
```

Reload Hyprland with `hyprctl reload` and open a Ghostty terminal. Each
workspace has at most one floating panel. The panel closes when the last
Ghostty window on that workspace closes; `Super+N` opens or focuses it.

## Commands

Run `bin/command-notes add <command>`, `list`, or `remove <number>` to manage
the shared list. In the panel, use `a` to add, `d` to delete, `c` to clear,
`r` to refresh, or `q` to quit. The list is stored in
`${XDG_CONFIG_HOME:-$HOME/.config}/ghostty-command-notes/commands`.