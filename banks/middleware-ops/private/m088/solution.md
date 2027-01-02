```bash
grep -n 'keepalive_disabled' /etc/cron.d/queue-depth
sed -i 's|keepalive_disabled|*/15 * * * * root /usr/local/bin/queue-depth.sh|g' /etc/cron.d/queue-depth
cat /etc/cron.d/queue-depth
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/queue-depth` contained a drifted/misconfigured value (`keepalive_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
