```bash
grep -n 'LEGACY_DRIFT_DB118' /etc/redis/conf.d/crm.conf
sed -i 's|LEGACY_DRIFT_DB118|bind 127.0.0.1|g' /etc/redis/conf.d/crm.conf
cat /etc/redis/conf.d/crm.conf
```

**Root cause & fix:** The pre-staged file `/etc/redis/conf.d/crm.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB118`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
