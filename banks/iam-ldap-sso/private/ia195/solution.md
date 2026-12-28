```bash
grep -n 'LEGACY_DRIFT_IA195' /etc/keycloak/clients/bak.json
sed -i 's|LEGACY_DRIFT_IA195|bak-app|g' /etc/keycloak/clients/bak.json
cat /etc/keycloak/clients/bak.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/bak.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA195`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
