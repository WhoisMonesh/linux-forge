```bash
grep -n 'LEGACY_DRIFT_M089' /etc/cron.d/cache-warm
sed -i 's|LEGACY_DRIFT_M089|*/30 * * * * root /usr/local/bin/cache-warm.sh|g' /etc/cron.d/cache-warm
cat /etc/cron.d/cache-warm
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/cache-warm` contained a drifted/misconfigured value (`LEGACY_DRIFT_M089`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
