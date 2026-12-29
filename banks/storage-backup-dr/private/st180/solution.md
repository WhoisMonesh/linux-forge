```bash
grep -n 'old_backup_dataset' /etc/exports.d/key.exports
sed -i 's|old_backup_dataset|/srv/nfs/key|g' /etc/exports.d/key.exports
cat /etc/exports.d/key.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/key.exports` contained a drifted/misconfigured value (`old_backup_dataset`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
