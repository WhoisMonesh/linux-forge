```bash
grep -n 'LEGACY_DRIFT_ST170' /etc/exports.d/gw.exports
sed -i 's|LEGACY_DRIFT_ST170|/srv/nfs/gw|g' /etc/exports.d/gw.exports
cat /etc/exports.d/gw.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/gw.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST170`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
