```bash
grep -n 'LEGACY_DRIFT_M061' /etc/nginx/conf.d/workers.conf
sed -i 's|LEGACY_DRIFT_M061|worker_processes auto;|g' /etc/nginx/conf.d/workers.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/conf.d/workers.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_M061`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
