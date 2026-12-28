```bash
grep -n 'LEGACY_DRIFT_IA199' /etc/keycloak/clients/boot.json
sed -i 's|LEGACY_DRIFT_IA199|boot-app|g' /etc/keycloak/clients/boot.json
cat /etc/keycloak/clients/boot.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/boot.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA199`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
