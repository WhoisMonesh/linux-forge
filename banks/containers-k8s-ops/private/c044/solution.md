```bash
grep -n 'LEGACY_DRIFT_C044' /opt/compose/nats-box/docker-compose.yml
sed -i 's|LEGACY_DRIFT_C044|nats-box:|g' /opt/compose/nats-box/docker-compose.yml
cat /opt/compose/nats-box/docker-compose.yml
```

**Root cause & fix:** The pre-staged file `/opt/compose/nats-box/docker-compose.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C044`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
