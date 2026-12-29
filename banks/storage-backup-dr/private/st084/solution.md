```bash
grep -n 'old_backup_dataset' /etc/mdadm/conf.d/cli.conf
sed -i 's|old_backup_dataset|/dev/md/cli|g' /etc/mdadm/conf.d/cli.conf
cat /etc/mdadm/conf.d/cli.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/cli.conf` contained a drifted/misconfigured value (`old_backup_dataset`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
