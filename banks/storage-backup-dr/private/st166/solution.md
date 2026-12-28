```bash
grep -n 'LEGACY_DRIFT_ST166' /etc/exports.d/geo.exports
sed -i 's|LEGACY_DRIFT_ST166|/srv/nfs/geo|g' /etc/exports.d/geo.exports
cat /etc/exports.d/geo.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/geo.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST166`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
