```bash
grep -n 'LEGACY_DRIFT_C034' /opt/compose/minio-mc/docker-compose.yml
sed -i 's|LEGACY_DRIFT_C034|minio-mc:|g' /opt/compose/minio-mc/docker-compose.yml
cat /opt/compose/minio-mc/docker-compose.yml
```

**Root cause & fix:** The pre-staged file `/opt/compose/minio-mc/docker-compose.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C034`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
