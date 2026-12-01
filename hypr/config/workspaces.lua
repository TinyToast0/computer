local suppressMaximizeRule = hl.window_rule({
	-- Ignore maximize requests from all apps. You'll probably like this.
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
	-- Fix some dragging issues with XWayland
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},

	no_focus = true,
})

-- Hyprland-run windowrule
hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },

	move = "20 monitor_h-120",
	float = true,
})

for i = 1, 5 do
	hl.workspace_rule({ workspace = i, monitor = "HDMI-A-1", persistent = true })
	hl.workspace_rule({ workspace = i, monitor = "HDMI-A-1", default = true })
end

for i = 11, 16 do
	hl.workspace_rule({ workspace = i, monitor = "DP-1", persistent = true })
	hl.workspace_rule({ workspace = i, monitor = "DP-1", default = true })
end

for i = 6, 10 do
	hl.workspace_rule({ workspace = i, monitor = "DP-2", persistent = true })
	hl.workspace_rule({ workspace = i, monitor = "DP-2", default = true })
end
