```bash
grep -n 'LEGACY_DRIFT_IA233' /etc/keycloak/clients/ha.json
sed -i 's|LEGACY_DRIFT_IA233|ha-app|g' /etc/keycloak/clients/ha.json
cat /etc/keycloak/clients/ha.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/ha.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA233`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
