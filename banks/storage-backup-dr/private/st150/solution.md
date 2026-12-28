```bash
grep -n 'LEGACY_DRIFT_ST150' /etc/exports.d/cron.exports
sed -i 's|LEGACY_DRIFT_ST150|/srv/nfs/cron|g' /etc/exports.d/cron.exports
cat /etc/exports.d/cron.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/cron.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST150`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
