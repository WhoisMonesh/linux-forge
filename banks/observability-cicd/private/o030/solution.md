```bash
grep -n 'LEGACY_DRIFT_O030' /opt/logging/redis-aof.yml
sed -i 's|LEGACY_DRIFT_O030|name: redis-aof|g' /opt/logging/redis-aof.yml
cat /opt/logging/redis-aof.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/redis-aof.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O030`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
