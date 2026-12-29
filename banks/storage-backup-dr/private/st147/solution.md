```bash
grep -n 'old_backup_dataset' /etc/exports.d/cms.exports
sed -i 's|old_backup_dataset|/srv/nfs/cms|g' /etc/exports.d/cms.exports
cat /etc/exports.d/cms.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/cms.exports` contained a drifted/misconfigured value (`old_backup_dataset`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
