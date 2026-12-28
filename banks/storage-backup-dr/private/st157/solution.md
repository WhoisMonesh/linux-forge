```bash
grep -n 'LEGACY_DRIFT_ST157' /etc/exports.d/evt.exports
sed -i 's|LEGACY_DRIFT_ST157|/srv/nfs/evt|g' /etc/exports.d/evt.exports
cat /etc/exports.d/evt.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/evt.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST157`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
