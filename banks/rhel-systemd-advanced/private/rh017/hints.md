Inspect `/etc/systemd/system/sock-cart.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9416` without deleting the rest of the file.
