```bash
grep -n 'keepalive_disabled' /etc/nginx/conf.d/nosniff.conf
sed -i 's|keepalive_disabled|X-Content-Type-Options nosniff|g' /etc/nginx/conf.d/nosniff.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/conf.d/nosniff.conf` contained a drifted/misconfigured value (`keepalive_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
