Inspect `/etc/audit/rules.d/modules.rules` first to locate the drifted setting. Update the line so it enforces `-w /sbin/insmod -p x -k modules` without deleting the rest of the file.
