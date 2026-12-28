```bash
grep -n 'LEGACY_DRIFT_ST147' /etc/exports.d/cms.exports
sed -i 's|LEGACY_DRIFT_ST147|/srv/nfs/cms|g' /etc/exports.d/cms.exports
cat /etc/exports.d/cms.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/cms.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST147`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
