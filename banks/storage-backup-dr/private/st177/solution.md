```bash
grep -n 'old_backup_dataset' /etc/exports.d/ing.exports
sed -i 's|old_backup_dataset|/srv/nfs/ing|g' /etc/exports.d/ing.exports
cat /etc/exports.d/ing.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/ing.exports` contained a drifted/misconfigured value (`old_backup_dataset`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
