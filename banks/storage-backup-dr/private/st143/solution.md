```bash
grep -n 'LEGACY_DRIFT_ST143' /etc/exports.d/cert.exports
sed -i 's|LEGACY_DRIFT_ST143|/srv/nfs/cert|g' /etc/exports.d/cert.exports
cat /etc/exports.d/cert.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/cert.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST143`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
