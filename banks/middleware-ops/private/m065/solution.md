```bash
grep -n 'LEGACY_DRIFT_M065' /etc/nginx/conf.d/tokens.conf
sed -i 's|LEGACY_DRIFT_M065|server_tokens off;|g' /etc/nginx/conf.d/tokens.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/conf.d/tokens.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_M065`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
