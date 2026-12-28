```bash
grep -n 'LEGACY_DRIFT_ST184' /etc/exports.d/map.exports
sed -i 's|LEGACY_DRIFT_ST184|/srv/nfs/map|g' /etc/exports.d/map.exports
cat /etc/exports.d/map.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/map.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST184`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
