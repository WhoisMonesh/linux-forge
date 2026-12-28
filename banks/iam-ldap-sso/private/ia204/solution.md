```bash
grep -n 'LEGACY_DRIFT_IA204' /etc/keycloak/clients/cdn.json
sed -i 's|LEGACY_DRIFT_IA204|cdn-app|g' /etc/keycloak/clients/cdn.json
cat /etc/keycloak/clients/cdn.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/cdn.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA204`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
