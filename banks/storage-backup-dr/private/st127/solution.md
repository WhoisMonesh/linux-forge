```bash
grep -n 'LEGACY_DRIFT_ST127' /etc/exports.d/alert.exports
sed -i 's|LEGACY_DRIFT_ST127|/srv/nfs/alert|g' /etc/exports.d/alert.exports
cat /etc/exports.d/alert.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/alert.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST127`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
