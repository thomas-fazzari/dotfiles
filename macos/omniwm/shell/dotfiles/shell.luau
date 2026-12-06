-- Overrides OmniWM's managed default/ profile, which also shadows workspaceBar in settings.luau.
-- With a single workspace, the workspaces widget shows the open apps' icons.
return {
    leading = { "edge-spacer", "apple-menu", "omniwm", "workspaces" },
    center = {},
    trailing = {
        "media",
        "volume",
        "wifi",
        "battery-details",
        "control-center",
        "system-stats",
        "clock",
        "edge-spacer",
    },
    workspaceBar = {
        transparentBackground = true,
        backgroundOpacity = 0,
        showItemBackgrounds = false,
        showLabels = false,
        hideEmptyWorkspaces = true,
    },
}
