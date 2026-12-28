```bash
grep -n 'LEGACY_DRIFT_C047' /opt/compose/mysql-adminer/docker-compose.yml
sed -i 's|LEGACY_DRIFT_C047|mysql-adminer:|g' /opt/compose/mysql-adminer/docker-compose.yml
cat /opt/compose/mysql-adminer/docker-compose.yml
```

**Root cause & fix:** The pre-staged file `/opt/compose/mysql-adminer/docker-compose.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C047`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
