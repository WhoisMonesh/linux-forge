```bash
grep -n 'LEGACY_DRIFT_IA200' /etc/keycloak/clients/bus.json
sed -i 's|LEGACY_DRIFT_IA200|bus-app|g' /etc/keycloak/clients/bus.json
cat /etc/keycloak/clients/bus.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/bus.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA200`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
