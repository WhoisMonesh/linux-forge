```bash
grep -n 'LEGACY_DRIFT_IA214' /etc/keycloak/clients/db.json
sed -i 's|LEGACY_DRIFT_IA214|db-app|g' /etc/keycloak/clients/db.json
cat /etc/keycloak/clients/db.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/db.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA214`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
