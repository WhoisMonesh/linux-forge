```bash
grep -n 'LEGACY_DRIFT_ST155' /etc/exports.d/edge.exports
sed -i 's|LEGACY_DRIFT_ST155|/srv/nfs/edge|g' /etc/exports.d/edge.exports
cat /etc/exports.d/edge.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/edge.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST155`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
