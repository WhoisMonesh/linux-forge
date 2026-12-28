```bash
grep -n 'LEGACY_DRIFT_ST159' /etc/exports.d/fed.exports
sed -i 's|LEGACY_DRIFT_ST159|/srv/nfs/fed|g' /etc/exports.d/fed.exports
cat /etc/exports.d/fed.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/fed.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST159`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
