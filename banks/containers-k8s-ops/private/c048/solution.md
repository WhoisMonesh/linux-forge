```bash
grep -n 'LEGACY_DRIFT_C048' /opt/compose/wordpress-mariadb/docker-compose.yml
sed -i 's|LEGACY_DRIFT_C048|wordpress-mariadb:|g' /opt/compose/wordpress-mariadb/docker-compose.yml
cat /opt/compose/wordpress-mariadb/docker-compose.yml
```

**Root cause & fix:** The pre-staged file `/opt/compose/wordpress-mariadb/docker-compose.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C048`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
