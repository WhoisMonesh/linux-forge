```bash
grep -n 'LEGACY_DRIFT_IA218' /etc/keycloak/clients/etl.json
sed -i 's|LEGACY_DRIFT_IA218|etl-app|g' /etc/keycloak/clients/etl.json
cat /etc/keycloak/clients/etl.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/etl.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA218`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
