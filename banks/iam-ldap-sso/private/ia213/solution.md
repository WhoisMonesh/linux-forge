```bash
grep -n 'LEGACY_DRIFT_IA213' /etc/keycloak/clients/data.json
sed -i 's|LEGACY_DRIFT_IA213|data-app|g' /etc/keycloak/clients/data.json
cat /etc/keycloak/clients/data.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/data.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA213`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
