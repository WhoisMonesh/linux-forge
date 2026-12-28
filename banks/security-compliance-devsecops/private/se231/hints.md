Inspect `/etc/apparmor.d/local/grpc` first to locate the drifted setting. Update the line so it enforces `/usr/local/bin/grpc` without deleting the rest of the file.
