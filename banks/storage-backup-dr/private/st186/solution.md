```bash
grep -n 'LEGACY_DRIFT_ST186' /etc/exports.d/meta.exports
sed -i 's|LEGACY_DRIFT_ST186|/srv/nfs/meta|g' /etc/exports.d/meta.exports
cat /etc/exports.d/meta.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/meta.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST186`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
