```bash
grep -n 'LEGACY_DRIFT_IA208' /etc/keycloak/clients/cli.json
sed -i 's|LEGACY_DRIFT_IA208|cli-app|g' /etc/keycloak/clients/cli.json
cat /etc/keycloak/clients/cli.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/cli.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA208`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
