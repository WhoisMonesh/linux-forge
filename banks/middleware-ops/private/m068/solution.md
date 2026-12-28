```bash
grep -n 'LEGACY_DRIFT_M068' /etc/nginx/conf.d/nosniff.conf
sed -i 's|LEGACY_DRIFT_M068|X-Content-Type-Options nosniff|g' /etc/nginx/conf.d/nosniff.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/conf.d/nosniff.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_M068`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
