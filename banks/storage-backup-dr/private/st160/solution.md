```bash
grep -n 'LEGACY_DRIFT_ST160' /etc/exports.d/file.exports
sed -i 's|LEGACY_DRIFT_ST160|/srv/nfs/file|g' /etc/exports.d/file.exports
cat /etc/exports.d/file.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/file.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST160`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
