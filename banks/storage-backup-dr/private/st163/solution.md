```bash
grep -n 'LEGACY_DRIFT_ST163' /etc/exports.d/flow.exports
sed -i 's|LEGACY_DRIFT_ST163|/srv/nfs/flow|g' /etc/exports.d/flow.exports
cat /etc/exports.d/flow.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/flow.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST163`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
