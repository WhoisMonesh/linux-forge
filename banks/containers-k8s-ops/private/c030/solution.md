```bash
grep -n 'LEGACY_DRIFT_C030' /opt/compose/loki-promtail/docker-compose.yml
sed -i 's|LEGACY_DRIFT_C030|loki-promtail:|g' /opt/compose/loki-promtail/docker-compose.yml
cat /opt/compose/loki-promtail/docker-compose.yml
```

**Root cause & fix:** The pre-staged file `/opt/compose/loki-promtail/docker-compose.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C030`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
