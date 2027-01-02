```bash
grep -n 'keepalive_disabled' /etc/cron.d/db-dump
sed -i 's|keepalive_disabled|0 1 * * * root /usr/local/bin/db-dump.sh|g' /etc/cron.d/db-dump
cat /etc/cron.d/db-dump
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/db-dump` contained a drifted/misconfigured value (`keepalive_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
