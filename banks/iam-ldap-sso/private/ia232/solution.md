```bash
grep -n 'LEGACY_DRIFT_IA232' /etc/keycloak/clients/gw.json
sed -i 's|LEGACY_DRIFT_IA232|gw-app|g' /etc/keycloak/clients/gw.json
cat /etc/keycloak/clients/gw.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/gw.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA232`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
