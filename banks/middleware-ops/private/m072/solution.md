```bash
grep -n 'keepalive_disabled' /etc/nginx/conf.d/limitreq.conf
sed -i 's|keepalive_disabled|limit_req_zone|g' /etc/nginx/conf.d/limitreq.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/conf.d/limitreq.conf` contained a drifted/misconfigured value (`keepalive_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
