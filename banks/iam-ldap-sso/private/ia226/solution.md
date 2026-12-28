```bash
grep -n 'LEGACY_DRIFT_IA226' /etc/keycloak/clients/form.json
sed -i 's|LEGACY_DRIFT_IA226|form-app|g' /etc/keycloak/clients/form.json
cat /etc/keycloak/clients/form.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/form.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA226`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
