```bash
grep -n 'LEGACY_DRIFT_IA248' /etc/keycloak/clients/meta.json
sed -i 's|LEGACY_DRIFT_IA248|meta-app|g' /etc/keycloak/clients/meta.json
cat /etc/keycloak/clients/meta.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/meta.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA248`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
