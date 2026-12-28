```bash
grep -n 'LEGACY_DRIFT_IA187' /etc/keycloak/clients/acct.json
sed -i 's|LEGACY_DRIFT_IA187|acct-app|g' /etc/keycloak/clients/acct.json
cat /etc/keycloak/clients/acct.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/acct.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA187`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
