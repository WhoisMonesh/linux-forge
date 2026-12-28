```bash
grep -n 'LEGACY_DRIFT_IA228' /etc/keycloak/clients/geo.json
sed -i 's|LEGACY_DRIFT_IA228|geo-app|g' /etc/keycloak/clients/geo.json
cat /etc/keycloak/clients/geo.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/geo.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA228`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
