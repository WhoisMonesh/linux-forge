```bash
grep -n 'deprecated_db_param' /etc/redis/conf.d/dashboard.conf
sed -i 's|deprecated_db_param|bind 127.0.0.1|g' /etc/redis/conf.d/dashboard.conf
cat /etc/redis/conf.d/dashboard.conf
```

**Root cause & fix:** The pre-staged file `/etc/redis/conf.d/dashboard.conf` contained a drifted/misconfigured value (`deprecated_db_param`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
