```bash
grep -n 'keepalive_disabled' /etc/nginx/conf.d/proxybuf.conf
sed -i 's|keepalive_disabled|proxy_buffer_size 128k;|g' /etc/nginx/conf.d/proxybuf.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/conf.d/proxybuf.conf` contained a drifted/misconfigured value (`keepalive_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
