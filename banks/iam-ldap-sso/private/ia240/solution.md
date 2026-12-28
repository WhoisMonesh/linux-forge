```bash
grep -n 'LEGACY_DRIFT_IA240' /etc/keycloak/clients/inv.json
sed -i 's|LEGACY_DRIFT_IA240|inv-app|g' /etc/keycloak/clients/inv.json
cat /etc/keycloak/clients/inv.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/inv.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA240`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
