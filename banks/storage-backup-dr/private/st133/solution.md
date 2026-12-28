```bash
grep -n 'LEGACY_DRIFT_ST133' /etc/exports.d/bak.exports
sed -i 's|LEGACY_DRIFT_ST133|/srv/nfs/bak|g' /etc/exports.d/bak.exports
cat /etc/exports.d/bak.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/bak.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST133`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
