```bash
grep -n 'LEGACY_DRIFT_ST152' /etc/exports.d/db.exports
sed -i 's|LEGACY_DRIFT_ST152|/srv/nfs/db|g' /etc/exports.d/db.exports
cat /etc/exports.d/db.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/db.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST152`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
