```bash
grep -n 'LEGACY_DRIFT_IA225' /etc/keycloak/clients/flow.json
sed -i 's|LEGACY_DRIFT_IA225|flow-app|g' /etc/keycloak/clients/flow.json
cat /etc/keycloak/clients/flow.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/flow.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA225`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
