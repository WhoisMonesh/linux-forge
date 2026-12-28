```bash
grep -n 'LEGACY_DRIFT_ST142' /etc/exports.d/cdn.exports
sed -i 's|LEGACY_DRIFT_ST142|/srv/nfs/cdn|g' /etc/exports.d/cdn.exports
cat /etc/exports.d/cdn.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/cdn.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST142`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
