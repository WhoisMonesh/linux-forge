```bash
grep -n 'LEGACY_DRIFT_IA202' /etc/keycloak/clients/calc.json
sed -i 's|LEGACY_DRIFT_IA202|calc-app|g' /etc/keycloak/clients/calc.json
cat /etc/keycloak/clients/calc.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/calc.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA202`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
