```bash
grep -n 'keepalive_disabled' /etc/cron.d/cache-warm
sed -i 's|keepalive_disabled|*/30 * * * * root /usr/local/bin/cache-warm.sh|g' /etc/cron.d/cache-warm
cat /etc/cron.d/cache-warm
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/cache-warm` contained a drifted/misconfigured value (`keepalive_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
