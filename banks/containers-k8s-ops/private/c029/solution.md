```bash
grep -n 'LEGACY_DRIFT_C029' /opt/compose/prom-grafana/docker-compose.yml
sed -i 's|LEGACY_DRIFT_C029|prom-grafana:|g' /opt/compose/prom-grafana/docker-compose.yml
cat /opt/compose/prom-grafana/docker-compose.yml
```

**Root cause & fix:** The pre-staged file `/opt/compose/prom-grafana/docker-compose.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C029`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
