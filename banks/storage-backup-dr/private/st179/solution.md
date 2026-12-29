```bash
grep -n 'old_backup_dataset' /etc/exports.d/job.exports
sed -i 's|old_backup_dataset|/srv/nfs/job|g' /etc/exports.d/job.exports
cat /etc/exports.d/job.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/job.exports` contained a drifted/misconfigured value (`old_backup_dataset`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
