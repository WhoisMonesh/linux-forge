```bash
grep -n 'LEGACY_DRIFT_ST138' /etc/exports.d/bus.exports
sed -i 's|LEGACY_DRIFT_ST138|/srv/nfs/bus|g' /etc/exports.d/bus.exports
cat /etc/exports.d/bus.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/bus.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST138`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
