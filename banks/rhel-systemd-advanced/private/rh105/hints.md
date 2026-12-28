Inspect `/etc/systemd/system/watch-git.path` first to locate the drifted setting. Update the line so it enforces `PathChanged=/opt/watch/git` without deleting the rest of the file.
