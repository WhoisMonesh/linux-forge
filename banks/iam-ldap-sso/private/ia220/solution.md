```bash
grep -n 'LEGACY_DRIFT_IA220' /etc/keycloak/clients/exp.json
sed -i 's|LEGACY_DRIFT_IA220|exp-app|g' /etc/keycloak/clients/exp.json
cat /etc/keycloak/clients/exp.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/exp.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA220`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
