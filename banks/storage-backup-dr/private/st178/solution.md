```bash
grep -n 'LEGACY_DRIFT_ST178' /etc/exports.d/inv.exports
sed -i 's|LEGACY_DRIFT_ST178|/srv/nfs/inv|g' /etc/exports.d/inv.exports
cat /etc/exports.d/inv.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/inv.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST178`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
