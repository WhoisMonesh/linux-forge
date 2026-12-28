```bash
grep -n 'LEGACY_DRIFT_IA243' /etc/keycloak/clients/kiosk.json
sed -i 's|LEGACY_DRIFT_IA243|kiosk-app|g' /etc/keycloak/clients/kiosk.json
cat /etc/keycloak/clients/kiosk.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/kiosk.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA243`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
