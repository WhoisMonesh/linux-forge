```bash
grep -n 'LEGACY_DRIFT_ST129' /etc/exports.d/app.exports
sed -i 's|LEGACY_DRIFT_ST129|/srv/nfs/app|g' /etc/exports.d/app.exports
cat /etc/exports.d/app.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/app.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST129`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
