```bash
grep -n 'LEGACY_DRIFT_IA238' /etc/keycloak/clients/img.json
sed -i 's|LEGACY_DRIFT_IA238|img-app|g' /etc/keycloak/clients/img.json
cat /etc/keycloak/clients/img.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/img.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA238`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
