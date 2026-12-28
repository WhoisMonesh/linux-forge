Inspect `/etc/systemd/system/app-grpc.slice` first to locate the drifted setting. Update the line so it enforces `Description=Slice grpc` without deleting the rest of the file.
