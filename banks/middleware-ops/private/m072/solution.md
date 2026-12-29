```bash
grep -n 'deprecated_mw_val' /etc/nginx/conf.d/limitreq.conf
sed -i 's|deprecated_mw_val|limit_req_zone|g' /etc/nginx/conf.d/limitreq.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/conf.d/limitreq.conf` contained a drifted/misconfigured value (`deprecated_mw_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
