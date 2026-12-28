Inspect `/etc/systemd/system/sock-mesh.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9460` without deleting the rest of the file.
