```bash
grep -n 'LEGACY_DRIFT_IA237' /etc/keycloak/clients/idx.json
sed -i 's|LEGACY_DRIFT_IA237|idx-app|g' /etc/keycloak/clients/idx.json
cat /etc/keycloak/clients/idx.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/idx.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA237`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
