```bash
grep -n 'LEGACY_DRIFT_IA193' /etc/keycloak/clients/auth.json
sed -i 's|LEGACY_DRIFT_IA193|auth-app|g' /etc/keycloak/clients/auth.json
cat /etc/keycloak/clients/auth.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/auth.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA193`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
