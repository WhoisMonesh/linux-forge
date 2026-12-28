```bash
grep -n 'LEGACY_DRIFT_ST172' /etc/exports.d/hook.exports
sed -i 's|LEGACY_DRIFT_ST172|/srv/nfs/hook|g' /etc/exports.d/hook.exports
cat /etc/exports.d/hook.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/hook.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST172`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
