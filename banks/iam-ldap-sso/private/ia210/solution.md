```bash
grep -n 'LEGACY_DRIFT_IA210' /etc/keycloak/clients/core.json
sed -i 's|LEGACY_DRIFT_IA210|core-app|g' /etc/keycloak/clients/core.json
cat /etc/keycloak/clients/core.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/core.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA210`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
