```bash
grep -n 'old_backup_dataset' /etc/exports.d/batch.exports
sed -i 's|old_backup_dataset|/srv/nfs/batch|g' /etc/exports.d/batch.exports
cat /etc/exports.d/batch.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/batch.exports` contained a drifted/misconfigured value (`old_backup_dataset`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
