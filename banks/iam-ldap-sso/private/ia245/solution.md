```bash
grep -n 'LEGACY_DRIFT_IA245' /etc/keycloak/clients/mail.json
sed -i 's|LEGACY_DRIFT_IA245|mail-app|g' /etc/keycloak/clients/mail.json
cat /etc/keycloak/clients/mail.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/mail.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA245`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
