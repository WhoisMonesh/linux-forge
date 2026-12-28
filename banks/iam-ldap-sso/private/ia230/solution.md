```bash
grep -n 'LEGACY_DRIFT_IA230' /etc/keycloak/clients/gql.json
sed -i 's|LEGACY_DRIFT_IA230|gql-app|g' /etc/keycloak/clients/gql.json
cat /etc/keycloak/clients/gql.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/gql.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA230`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
