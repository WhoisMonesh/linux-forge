Inspect `/etc/systemd/system/sock-cms.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9422` without deleting the rest of the file.
