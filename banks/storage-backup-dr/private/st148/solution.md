```bash
grep -n 'LEGACY_DRIFT_ST148' /etc/exports.d/core.exports
sed -i 's|LEGACY_DRIFT_ST148|/srv/nfs/core|g' /etc/exports.d/core.exports
cat /etc/exports.d/core.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/core.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST148`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
