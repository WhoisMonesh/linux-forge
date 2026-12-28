```bash
grep -n 'LEGACY_DRIFT_ST156' /etc/exports.d/etl.exports
sed -i 's|LEGACY_DRIFT_ST156|/srv/nfs/etl|g' /etc/exports.d/etl.exports
cat /etc/exports.d/etl.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/etl.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST156`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
