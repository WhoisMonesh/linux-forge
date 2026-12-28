```bash
grep -n 'LEGACY_DRIFT_IA239' /etc/keycloak/clients/ing.json
sed -i 's|LEGACY_DRIFT_IA239|ing-app|g' /etc/keycloak/clients/ing.json
cat /etc/keycloak/clients/ing.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/ing.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA239`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
