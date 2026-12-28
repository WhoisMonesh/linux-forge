```bash
grep -n 'LEGACY_DRIFT_IA189' /etc/keycloak/clients/alert.json
sed -i 's|LEGACY_DRIFT_IA189|alert-app|g' /etc/keycloak/clients/alert.json
cat /etc/keycloak/clients/alert.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/alert.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA189`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
