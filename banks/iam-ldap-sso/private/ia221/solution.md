```bash
grep -n 'LEGACY_DRIFT_IA221' /etc/keycloak/clients/fed.json
sed -i 's|LEGACY_DRIFT_IA221|fed-app|g' /etc/keycloak/clients/fed.json
cat /etc/keycloak/clients/fed.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/fed.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA221`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
