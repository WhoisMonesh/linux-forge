Inspect `/etc/udev/rules.d/99-dns.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="dns"` without deleting the rest of the file.
