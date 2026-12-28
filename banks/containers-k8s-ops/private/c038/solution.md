```bash
grep -n 'LEGACY_DRIFT_C038' /opt/compose/sonar-db/docker-compose.yml
sed -i 's|LEGACY_DRIFT_C038|sonar-db:|g' /opt/compose/sonar-db/docker-compose.yml
cat /opt/compose/sonar-db/docker-compose.yml
```

**Root cause & fix:** The pre-staged file `/opt/compose/sonar-db/docker-compose.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C038`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
