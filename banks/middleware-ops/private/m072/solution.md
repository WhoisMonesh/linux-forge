```bash
grep -n 'LEGACY_DRIFT_M072' /etc/nginx/conf.d/limitreq.conf
sed -i 's|LEGACY_DRIFT_M072|limit_req_zone|g' /etc/nginx/conf.d/limitreq.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/conf.d/limitreq.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_M072`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
