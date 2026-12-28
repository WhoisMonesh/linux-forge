```bash
grep -n 'LEGACY_DRIFT_IA198' /etc/keycloak/clients/blob.json
sed -i 's|LEGACY_DRIFT_IA198|blob-app|g' /etc/keycloak/clients/blob.json
cat /etc/keycloak/clients/blob.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/blob.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA198`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
