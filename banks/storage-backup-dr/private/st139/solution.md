```bash
grep -n 'LEGACY_DRIFT_ST139' /etc/exports.d/cache.exports
sed -i 's|LEGACY_DRIFT_ST139|/srv/nfs/cache|g' /etc/exports.d/cache.exports
cat /etc/exports.d/cache.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/cache.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST139`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
