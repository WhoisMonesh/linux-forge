```bash
grep -n 'LEGACY_DRIFT_ST173' /etc/exports.d/hr.exports
sed -i 's|LEGACY_DRIFT_ST173|/srv/nfs/hr|g' /etc/exports.d/hr.exports
cat /etc/exports.d/hr.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/hr.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST173`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
