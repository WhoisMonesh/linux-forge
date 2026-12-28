```bash
grep -n 'LEGACY_DRIFT_IA217' /etc/keycloak/clients/edge.json
sed -i 's|LEGACY_DRIFT_IA217|edge-app|g' /etc/keycloak/clients/edge.json
cat /etc/keycloak/clients/edge.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/edge.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA217`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
