Inspect `/etc/udev/rules.d/99-hook.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="hook"` without deleting the rest of the file.
