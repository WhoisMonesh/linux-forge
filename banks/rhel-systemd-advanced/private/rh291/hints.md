Inspect `/etc/udev/rules.d/99-git.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="git"` without deleting the rest of the file.
