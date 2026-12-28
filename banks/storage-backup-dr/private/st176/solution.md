```bash
grep -n 'LEGACY_DRIFT_ST176' /etc/exports.d/img.exports
sed -i 's|LEGACY_DRIFT_ST176|/srv/nfs/img|g' /etc/exports.d/img.exports
cat /etc/exports.d/img.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/img.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST176`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
