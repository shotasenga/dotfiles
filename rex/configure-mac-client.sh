#!/bin/bash
#
# Apply Rex for Mac settings (Settings window) that init.lua can't set.
# Key names are read from the app's own prefs, not documented; a Rex update may rename them.
# Quit and reopen Rex afterwards so it picks up the values.

set -euo pipefail

rex_set() {
    defaults write com.superlogical.rex "Workspace.$1" "-$2" "$3"
}

# Theme
rex_set appearance string dark
rex_set darkThemeID string basalt-shore
rex_set lightThemeID string merino-light

# Interface
rex_set interfaceStyle string useTheme
rex_set paneDensity string compact
rex_set sidebarPosition string left
rex_set tabStyle string horizontal
rex_set tabBarEdge string bottom
rex_set tabIconTintMode string off
rex_set inactivePaneFadeMode string both
rex_set usesStandardInactiveWindowPaneStyles bool true
# An experiment (Settings > Developer); may disappear once it ships or is dropped
rex_set experiments.usesNewQuickSwitcher bool true

# Terminal
rex_set terminalFontName string "JetBrains Mono"
rex_set terminalFontPointSize float 13
rex_set terminalCursorStyle string bar
rex_set terminalOptionKeyBehavior string actsAsAlt
rex_set terminalCopyOnSelect bool true

# Settings > Integrations > "Let agents name sessions" off: agents leave the session name alone.
# This toggle lives in each agent's hook, not in the app's prefs, so setup also installs Rex's skill and hooks.
rex skill setup --session-naming=false >/dev/null
