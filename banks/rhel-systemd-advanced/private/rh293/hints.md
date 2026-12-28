Inspect `/etc/udev/rules.d/99-grpc.rules` first to locate the drifted setting. Update the line so it enforces `ID_SERIAL}=="grpc"` without deleting the rest of the file.
