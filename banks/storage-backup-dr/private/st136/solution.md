```bash
grep -n 'LEGACY_DRIFT_ST136' /etc/exports.d/blob.exports
sed -i 's|LEGACY_DRIFT_ST136|/srv/nfs/blob|g' /etc/exports.d/blob.exports
cat /etc/exports.d/blob.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/blob.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST136`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
