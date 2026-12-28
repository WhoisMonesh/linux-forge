```bash
grep -n 'LEGACY_DRIFT_ST128' /etc/exports.d/api.exports
sed -i 's|LEGACY_DRIFT_ST128|/srv/nfs/api|g' /etc/exports.d/api.exports
cat /etc/exports.d/api.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/api.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST128`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
