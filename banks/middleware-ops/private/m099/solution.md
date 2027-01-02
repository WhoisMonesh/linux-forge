```bash
grep -n 'keepalive_disabled' /etc/cron.d/staging-stop
sed -i 's|keepalive_disabled|0 22 * * * root /usr/local/bin/staging-stop.sh|g' /etc/cron.d/staging-stop
cat /etc/cron.d/staging-stop
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/staging-stop` contained a drifted/misconfigured value (`keepalive_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
