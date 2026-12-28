```bash
grep -n 'LEGACY_DRIFT_A093' /opt/ansible/handlers/restart_redis.yml
sed -i 's|LEGACY_DRIFT_A093|restart redis|g' /opt/ansible/handlers/restart_redis.yml
cat /opt/ansible/handlers/restart_redis.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/handlers/restart_redis.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A093`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
