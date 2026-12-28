```bash
grep -n 'LEGACY_DRIFT_ST151' /etc/exports.d/data.exports
sed -i 's|LEGACY_DRIFT_ST151|/srv/nfs/data|g' /etc/exports.d/data.exports
cat /etc/exports.d/data.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/data.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST151`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
