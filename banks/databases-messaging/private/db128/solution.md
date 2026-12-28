```bash
grep -n 'LEGACY_DRIFT_DB128' /etc/redis/conf.d/files.conf
sed -i 's|LEGACY_DRIFT_DB128|bind 127.0.0.1|g' /etc/redis/conf.d/files.conf
cat /etc/redis/conf.d/files.conf
```

**Root cause & fix:** The pre-staged file `/etc/redis/conf.d/files.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB128`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
