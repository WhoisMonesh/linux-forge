```bash
grep -n 'LEGACY_DRIFT_IA209' /etc/keycloak/clients/cms.json
sed -i 's|LEGACY_DRIFT_IA209|cms-app|g' /etc/keycloak/clients/cms.json
cat /etc/keycloak/clients/cms.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/cms.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA209`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
