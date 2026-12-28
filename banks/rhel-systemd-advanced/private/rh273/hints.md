Inspect `/etc/udev/rules.d/99-crm.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="crm"` without deleting the rest of the file.
