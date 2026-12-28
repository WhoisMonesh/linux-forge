```bash
grep -n 'LEGACY_DRIFT_IA219' /etc/keycloak/clients/evt.json
sed -i 's|LEGACY_DRIFT_IA219|evt-app|g' /etc/keycloak/clients/evt.json
cat /etc/keycloak/clients/evt.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/evt.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA219`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
