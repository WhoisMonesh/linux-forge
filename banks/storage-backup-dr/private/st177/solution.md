```bash
grep -n 'LEGACY_DRIFT_ST177' /etc/exports.d/ing.exports
sed -i 's|LEGACY_DRIFT_ST177|/srv/nfs/ing|g' /etc/exports.d/ing.exports
cat /etc/exports.d/ing.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/ing.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST177`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
