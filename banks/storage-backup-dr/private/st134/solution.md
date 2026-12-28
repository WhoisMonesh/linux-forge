```bash
grep -n 'LEGACY_DRIFT_ST134' /etc/exports.d/batch.exports
sed -i 's|LEGACY_DRIFT_ST134|/srv/nfs/batch|g' /etc/exports.d/batch.exports
cat /etc/exports.d/batch.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/batch.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST134`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
