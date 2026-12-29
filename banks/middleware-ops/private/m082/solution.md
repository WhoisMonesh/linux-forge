```bash
grep -n 'deprecated_mw_val' /etc/cron.d/redis-bgsave
sed -i 's|deprecated_mw_val|0 2 * * * root /usr/local/bin/redis-bgsave.sh|g' /etc/cron.d/redis-bgsave
cat /etc/cron.d/redis-bgsave
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/redis-bgsave` contained a drifted/misconfigured value (`deprecated_mw_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
