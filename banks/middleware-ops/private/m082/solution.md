```bash
grep -n 'LEGACY_DRIFT_M082' /etc/cron.d/redis-bgsave
sed -i 's|LEGACY_DRIFT_M082|0 2 * * * root /usr/local/bin/redis-bgsave.sh|g' /etc/cron.d/redis-bgsave
cat /etc/cron.d/redis-bgsave
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/redis-bgsave` contained a drifted/misconfigured value (`LEGACY_DRIFT_M082`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
