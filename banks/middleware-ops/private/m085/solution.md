```bash
grep -n 'keepalive_disabled' /etc/cron.d/s3-sync
sed -i 's|keepalive_disabled|0 5 * * * root /usr/local/bin/s3-sync.sh|g' /etc/cron.d/s3-sync
cat /etc/cron.d/s3-sync
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/s3-sync` contained a drifted/misconfigured value (`keepalive_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
