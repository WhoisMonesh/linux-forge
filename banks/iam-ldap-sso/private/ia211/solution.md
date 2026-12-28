```bash
grep -n 'LEGACY_DRIFT_IA211' /etc/keycloak/clients/crm.json
sed -i 's|LEGACY_DRIFT_IA211|crm-app|g' /etc/keycloak/clients/crm.json
cat /etc/keycloak/clients/crm.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/crm.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA211`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
