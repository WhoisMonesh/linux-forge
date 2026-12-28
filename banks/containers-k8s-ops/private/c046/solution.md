```bash
grep -n 'LEGACY_DRIFT_C046' /opt/compose/mongo-express/docker-compose.yml
sed -i 's|LEGACY_DRIFT_C046|mongo-express:|g' /opt/compose/mongo-express/docker-compose.yml
cat /opt/compose/mongo-express/docker-compose.yml
```

**Root cause & fix:** The pre-staged file `/opt/compose/mongo-express/docker-compose.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C046`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
