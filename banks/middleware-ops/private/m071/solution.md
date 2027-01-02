```bash
grep -n 'keepalive_disabled' /etc/nginx/conf.d/tls.conf
sed -i 's|keepalive_disabled|ssl_protocols TLSv1.2 TLSv1.3;|g' /etc/nginx/conf.d/tls.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/conf.d/tls.conf` contained a drifted/misconfigured value (`keepalive_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
