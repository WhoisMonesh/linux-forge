Inspect `/etc/systemd/system/sock-gql.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9443` without deleting the rest of the file.
