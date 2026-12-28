```bash
grep -n 'LEGACY_DRIFT_ST175' /etc/exports.d/idx.exports
sed -i 's|LEGACY_DRIFT_ST175|/srv/nfs/idx|g' /etc/exports.d/idx.exports
cat /etc/exports.d/idx.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/idx.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST175`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
