```bash
grep -n 'LEGACY_DRIFT_ST181' /etc/exports.d/kiosk.exports
sed -i 's|LEGACY_DRIFT_ST181|/srv/nfs/kiosk|g' /etc/exports.d/kiosk.exports
cat /etc/exports.d/kiosk.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/kiosk.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST181`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
