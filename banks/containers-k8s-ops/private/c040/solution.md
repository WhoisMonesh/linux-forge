```bash
grep -n 'LEGACY_DRIFT_C040' /opt/compose/keycloak-pg/docker-compose.yml
sed -i 's|LEGACY_DRIFT_C040|keycloak-pg:|g' /opt/compose/keycloak-pg/docker-compose.yml
cat /opt/compose/keycloak-pg/docker-compose.yml
```

**Root cause & fix:** The pre-staged file `/opt/compose/keycloak-pg/docker-compose.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C040`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
