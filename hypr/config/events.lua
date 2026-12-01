--autostart
hl.on("hyprland.start", function()
	hl.exec_cmd("waypaper --restore")
	hl.exec_cmd("wal -R ")
	hl.exec_cmd("systemctl --user reset-failed")
	hl.exec_cmd("qs")
end)
