```bash
grep -n 'LEGACY_DRIFT_C032' /opt/compose/elastic-kibana/docker-compose.yml
sed -i 's|LEGACY_DRIFT_C032|elastic-kibana:|g' /opt/compose/elastic-kibana/docker-compose.yml
cat /opt/compose/elastic-kibana/docker-compose.yml
```

**Root cause & fix:** The pre-staged file `/opt/compose/elastic-kibana/docker-compose.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C032`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
