```bash
grep -n 'LEGACY_DRIFT_DB103' /etc/redis/conf.d/analytics.conf
sed -i 's|LEGACY_DRIFT_DB103|bind 127.0.0.1|g' /etc/redis/conf.d/analytics.conf
cat /etc/redis/conf.d/analytics.conf
```

**Root cause & fix:** The pre-staged file `/etc/redis/conf.d/analytics.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB103`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
