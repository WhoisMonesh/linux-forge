Inspect `/etc/udev/rules.d/99-adm.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="adm"` without deleting the rest of the file.
