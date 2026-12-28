```bash
grep -n 'LEGACY_DRIFT_IA235' /etc/keycloak/clients/hr.json
sed -i 's|LEGACY_DRIFT_IA235|hr-app|g' /etc/keycloak/clients/hr.json
cat /etc/keycloak/clients/hr.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/hr.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA235`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
