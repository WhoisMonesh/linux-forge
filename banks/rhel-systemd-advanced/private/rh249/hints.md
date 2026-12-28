Inspect `/etc/udev/rules.d/99-acct.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="acct"` without deleting the rest of the file.
