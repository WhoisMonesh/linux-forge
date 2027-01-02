```bash
grep -n 'keepalive_disabled' /etc/cron.d/nginx-rotate
sed -i 's|keepalive_disabled|0 3 * * * root /usr/local/bin/nginx-rotate.sh|g' /etc/cron.d/nginx-rotate
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/nginx-rotate` contained a drifted/misconfigured value (`keepalive_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
