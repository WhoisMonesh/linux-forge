```bash
grep -n 'LEGACY_DRIFT_IA194' /etc/keycloak/clients/auto.json
sed -i 's|LEGACY_DRIFT_IA194|auto-app|g' /etc/keycloak/clients/auto.json
cat /etc/keycloak/clients/auto.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/auto.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA194`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
