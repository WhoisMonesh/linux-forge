```bash
grep -n 'LEGACY_DRIFT_IA222' /etc/keycloak/clients/file.json
sed -i 's|LEGACY_DRIFT_IA222|file-app|g' /etc/keycloak/clients/file.json
cat /etc/keycloak/clients/file.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/file.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA222`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
