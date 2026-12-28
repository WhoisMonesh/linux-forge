```bash
grep -n 'LEGACY_DRIFT_IA244' /etc/keycloak/clients/log.json
sed -i 's|LEGACY_DRIFT_IA244|log-app|g' /etc/keycloak/clients/log.json
cat /etc/keycloak/clients/log.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/log.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA244`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
