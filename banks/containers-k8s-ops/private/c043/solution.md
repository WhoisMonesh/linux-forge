```bash
grep -n 'LEGACY_DRIFT_C043' /opt/compose/jaeger-all/docker-compose.yml
sed -i 's|LEGACY_DRIFT_C043|jaeger-all:|g' /opt/compose/jaeger-all/docker-compose.yml
cat /opt/compose/jaeger-all/docker-compose.yml
```

**Root cause & fix:** The pre-staged file `/opt/compose/jaeger-all/docker-compose.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C043`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
