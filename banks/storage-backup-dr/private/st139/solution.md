```bash
grep -n 'old_backup_dataset' /etc/exports.d/cache.exports
sed -i 's|old_backup_dataset|/srv/nfs/cache|g' /etc/exports.d/cache.exports
cat /etc/exports.d/cache.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/cache.exports` contained a drifted/misconfigured value (`old_backup_dataset`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
