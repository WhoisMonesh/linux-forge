Inspect `/etc/coredns/conf.d/nova.corefile` first to locate the drifted setting. Update the line so it enforces `nova.local:53` without deleting the rest of the file.
