```bash
grep -n 'deprecated_mw_val' /etc/nginx/conf.d/upload.conf
sed -i 's|deprecated_mw_val|client_max_body_size 50m;|g' /etc/nginx/conf.d/upload.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/conf.d/upload.conf` contained a drifted/misconfigured value (`deprecated_mw_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
