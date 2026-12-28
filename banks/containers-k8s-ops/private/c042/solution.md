```bash
grep -n 'LEGACY_DRIFT_C042' /opt/compose/tempo-otel/docker-compose.yml
sed -i 's|LEGACY_DRIFT_C042|tempo-otel:|g' /opt/compose/tempo-otel/docker-compose.yml
cat /opt/compose/tempo-otel/docker-compose.yml
```

**Root cause & fix:** The pre-staged file `/opt/compose/tempo-otel/docker-compose.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C042`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
