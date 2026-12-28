```bash
grep -n 'LEGACY_DRIFT_ST164' /etc/exports.d/form.exports
sed -i 's|LEGACY_DRIFT_ST164|/srv/nfs/form|g' /etc/exports.d/form.exports
cat /etc/exports.d/form.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/form.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST164`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
