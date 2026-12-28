```bash
grep -n 'LEGACY_DRIFT_ST132' /etc/exports.d/auto.exports
sed -i 's|LEGACY_DRIFT_ST132|/srv/nfs/auto|g' /etc/exports.d/auto.exports
cat /etc/exports.d/auto.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/auto.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST132`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
