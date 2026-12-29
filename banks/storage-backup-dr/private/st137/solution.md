```bash
grep -n 'old_backup_dataset' /etc/exports.d/boot.exports
sed -i 's|old_backup_dataset|/srv/nfs/boot|g' /etc/exports.d/boot.exports
cat /etc/exports.d/boot.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/boot.exports` contained a drifted/misconfigured value (`old_backup_dataset`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
