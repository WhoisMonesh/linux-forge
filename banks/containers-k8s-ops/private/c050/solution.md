```bash
grep -n 'LEGACY_DRIFT_C050' /opt/compose/next-fastapi/docker-compose.yml
sed -i 's|LEGACY_DRIFT_C050|next-fastapi:|g' /opt/compose/next-fastapi/docker-compose.yml
cat /opt/compose/next-fastapi/docker-compose.yml
```

**Root cause & fix:** The pre-staged file `/opt/compose/next-fastapi/docker-compose.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C050`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
