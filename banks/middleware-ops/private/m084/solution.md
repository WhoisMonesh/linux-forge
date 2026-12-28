```bash
grep -n 'LEGACY_DRIFT_M084' /etc/cron.d/cert-check
sed -i 's|LEGACY_DRIFT_M084|0 4 * * * root /usr/local/bin/cert-check.sh|g' /etc/cron.d/cert-check
cat /etc/cron.d/cert-check
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/cert-check` contained a drifted/misconfigured value (`LEGACY_DRIFT_M084`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
