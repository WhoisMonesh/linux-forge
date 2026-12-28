```bash
grep -n 'LEGACY_DRIFT_ST145' /etc/exports.d/ci.exports
sed -i 's|LEGACY_DRIFT_ST145|/srv/nfs/ci|g' /etc/exports.d/ci.exports
cat /etc/exports.d/ci.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/ci.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST145`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
