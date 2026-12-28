```bash
grep -n 'LEGACY_DRIFT_IA190' /etc/keycloak/clients/api.json
sed -i 's|LEGACY_DRIFT_IA190|api-app|g' /etc/keycloak/clients/api.json
cat /etc/keycloak/clients/api.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/api.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA190`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
