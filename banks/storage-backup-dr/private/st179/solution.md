```bash
grep -n 'LEGACY_DRIFT_ST179' /etc/exports.d/job.exports
sed -i 's|LEGACY_DRIFT_ST179|/srv/nfs/job|g' /etc/exports.d/job.exports
cat /etc/exports.d/job.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/job.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST179`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
