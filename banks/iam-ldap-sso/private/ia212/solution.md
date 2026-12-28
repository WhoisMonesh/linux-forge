```bash
grep -n 'LEGACY_DRIFT_IA212' /etc/keycloak/clients/cron.json
sed -i 's|LEGACY_DRIFT_IA212|cron-app|g' /etc/keycloak/clients/cron.json
cat /etc/keycloak/clients/cron.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/cron.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA212`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
