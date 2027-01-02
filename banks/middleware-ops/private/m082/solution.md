```bash
grep -n 'keepalive_disabled' /etc/cron.d/redis-bgsave
sed -i 's|keepalive_disabled|0 2 * * * root /usr/local/bin/redis-bgsave.sh|g' /etc/cron.d/redis-bgsave
cat /etc/cron.d/redis-bgsave
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/redis-bgsave` contained a drifted/misconfigured value (`keepalive_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
