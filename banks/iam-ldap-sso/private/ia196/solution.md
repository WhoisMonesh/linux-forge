```bash
grep -n 'LEGACY_DRIFT_IA196' /etc/keycloak/clients/batch.json
sed -i 's|LEGACY_DRIFT_IA196|batch-app|g' /etc/keycloak/clients/batch.json
cat /etc/keycloak/clients/batch.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/batch.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA196`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
