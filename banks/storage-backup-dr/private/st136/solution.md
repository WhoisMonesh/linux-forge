```bash
grep -n 'old_backup_dataset' /etc/exports.d/blob.exports
sed -i 's|old_backup_dataset|/srv/nfs/blob|g' /etc/exports.d/blob.exports
cat /etc/exports.d/blob.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/blob.exports` contained a drifted/misconfigured value (`old_backup_dataset`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
