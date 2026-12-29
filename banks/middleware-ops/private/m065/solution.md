```bash
grep -n 'deprecated_mw_val' /etc/nginx/conf.d/tokens.conf
sed -i 's|deprecated_mw_val|server_tokens off;|g' /etc/nginx/conf.d/tokens.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/conf.d/tokens.conf` contained a drifted/misconfigured value (`deprecated_mw_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
