```bash
grep -n 'LEGACY_DRIFT_IA242' /etc/keycloak/clients/key.json
sed -i 's|LEGACY_DRIFT_IA242|key-app|g' /etc/keycloak/clients/key.json
cat /etc/keycloak/clients/key.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/key.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA242`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
