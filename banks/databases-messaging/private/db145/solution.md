```bash
grep -n 'LEGACY_DRIFT_DB145' /etc/redis/conf.d/jobs.conf
sed -i 's|LEGACY_DRIFT_DB145|bind 127.0.0.1|g' /etc/redis/conf.d/jobs.conf
cat /etc/redis/conf.d/jobs.conf
```

**Root cause & fix:** The pre-staged file `/etc/redis/conf.d/jobs.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB145`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
