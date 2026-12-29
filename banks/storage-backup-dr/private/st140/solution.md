```bash
grep -n 'old_backup_dataset' /etc/exports.d/calc.exports
sed -i 's|old_backup_dataset|/srv/nfs/calc|g' /etc/exports.d/calc.exports
cat /etc/exports.d/calc.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/calc.exports` contained a drifted/misconfigured value (`old_backup_dataset`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
