```bash
grep -n 'LEGACY_DRIFT_ST161' /etc/exports.d/fin.exports
sed -i 's|LEGACY_DRIFT_ST161|/srv/nfs/fin|g' /etc/exports.d/fin.exports
cat /etc/exports.d/fin.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/fin.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST161`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
