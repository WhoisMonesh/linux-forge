```bash
grep -n 'keepalive_disabled' /etc/nginx/conf.d/status.conf
sed -i 's|keepalive_disabled|stub_status on;|g' /etc/nginx/conf.d/status.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/conf.d/status.conf` contained a drifted/misconfigured value (`keepalive_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
