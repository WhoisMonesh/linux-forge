Inspect `/etc/systemd/system/sock-grpc.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9444` without deleting the rest of the file.
