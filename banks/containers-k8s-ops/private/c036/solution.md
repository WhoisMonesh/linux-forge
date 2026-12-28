```bash
grep -n 'LEGACY_DRIFT_C036' /opt/compose/harbor-proxy/docker-compose.yml
sed -i 's|LEGACY_DRIFT_C036|harbor-proxy:|g' /opt/compose/harbor-proxy/docker-compose.yml
cat /opt/compose/harbor-proxy/docker-compose.yml
```

**Root cause & fix:** The pre-staged file `/opt/compose/harbor-proxy/docker-compose.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C036`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
