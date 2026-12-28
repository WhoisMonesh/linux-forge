```bash
grep -n 'LEGACY_DRIFT_M067' /etc/nginx/conf.d/xframe.conf
sed -i 's|LEGACY_DRIFT_M067|X-Frame-Options DENY|g' /etc/nginx/conf.d/xframe.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/conf.d/xframe.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_M067`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
