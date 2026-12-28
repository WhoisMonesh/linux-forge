```bash
grep -n 'LEGACY_DRIFT_IA197' /etc/keycloak/clients/bill.json
sed -i 's|LEGACY_DRIFT_IA197|bill-app|g' /etc/keycloak/clients/bill.json
cat /etc/keycloak/clients/bill.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/bill.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA197`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
