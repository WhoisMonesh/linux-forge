```bash
grep -n 'LEGACY_DRIFT_IA234' /etc/keycloak/clients/hook.json
sed -i 's|LEGACY_DRIFT_IA234|hook-app|g' /etc/keycloak/clients/hook.json
cat /etc/keycloak/clients/hook.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/hook.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA234`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
