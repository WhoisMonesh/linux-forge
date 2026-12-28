```bash
grep -n 'LEGACY_DRIFT_IA191' /etc/keycloak/clients/app.json
sed -i 's|LEGACY_DRIFT_IA191|app-app|g' /etc/keycloak/clients/app.json
cat /etc/keycloak/clients/app.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/app.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA191`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
