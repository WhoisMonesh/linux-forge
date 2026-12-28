```bash
grep -n 'LEGACY_DRIFT_C039' /opt/compose/sentry-redis/docker-compose.yml
sed -i 's|LEGACY_DRIFT_C039|sentry-redis:|g' /opt/compose/sentry-redis/docker-compose.yml
cat /opt/compose/sentry-redis/docker-compose.yml
```

**Root cause & fix:** The pre-staged file `/opt/compose/sentry-redis/docker-compose.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C039`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
