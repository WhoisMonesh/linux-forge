```bash
grep -n 'old_backup_dataset' /etc/exports.d/cron.exports
sed -i 's|old_backup_dataset|/srv/nfs/cron|g' /etc/exports.d/cron.exports
cat /etc/exports.d/cron.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/cron.exports` contained a drifted/misconfigured value (`old_backup_dataset`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
