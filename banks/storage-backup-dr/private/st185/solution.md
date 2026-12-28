```bash
grep -n 'LEGACY_DRIFT_ST185' /etc/exports.d/mesh.exports
sed -i 's|LEGACY_DRIFT_ST185|/srv/nfs/mesh|g' /etc/exports.d/mesh.exports
cat /etc/exports.d/mesh.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/mesh.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST185`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
