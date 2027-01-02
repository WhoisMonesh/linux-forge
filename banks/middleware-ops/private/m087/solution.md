```bash
grep -n 'keepalive_disabled' /etc/cron.d/disk-watch
sed -i 's|keepalive_disabled|*/10 * * * * root /usr/local/bin/disk-watch.sh|g' /etc/cron.d/disk-watch
cat /etc/cron.d/disk-watch
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/disk-watch` contained a drifted/misconfigured value (`keepalive_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
