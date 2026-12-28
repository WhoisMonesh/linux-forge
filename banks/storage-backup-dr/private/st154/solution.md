```bash
grep -n 'LEGACY_DRIFT_ST154' /etc/exports.d/docs.exports
sed -i 's|LEGACY_DRIFT_ST154|/srv/nfs/docs|g' /etc/exports.d/docs.exports
cat /etc/exports.d/docs.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/docs.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST154`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
