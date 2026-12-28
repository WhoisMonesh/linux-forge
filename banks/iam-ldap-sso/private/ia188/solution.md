```bash
grep -n 'LEGACY_DRIFT_IA188' /etc/keycloak/clients/adm.json
sed -i 's|LEGACY_DRIFT_IA188|adm-app|g' /etc/keycloak/clients/adm.json
cat /etc/keycloak/clients/adm.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/adm.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA188`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
