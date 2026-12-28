```bash
grep -n 'LEGACY_DRIFT_M075' /etc/nginx/conf.d/status.conf
sed -i 's|LEGACY_DRIFT_M075|stub_status on;|g' /etc/nginx/conf.d/status.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/conf.d/status.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_M075`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
