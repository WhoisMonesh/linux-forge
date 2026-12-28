Inspect `/etc/udev/rules.d/99-mail.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="mail"` without deleting the rest of the file.
