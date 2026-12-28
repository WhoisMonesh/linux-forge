```bash
grep -n 'LEGACY_DRIFT_IA223' /etc/keycloak/clients/fin.json
sed -i 's|LEGACY_DRIFT_IA223|fin-app|g' /etc/keycloak/clients/fin.json
cat /etc/keycloak/clients/fin.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/fin.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA223`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
