```bash
grep -n 'LEGACY_DRIFT_ST182' /etc/exports.d/log.exports
sed -i 's|LEGACY_DRIFT_ST182|/srv/nfs/log|g' /etc/exports.d/log.exports
cat /etc/exports.d/log.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/log.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST182`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
