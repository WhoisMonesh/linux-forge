```bash
grep -n 'LEGACY_DRIFT_IA216' /etc/keycloak/clients/docs.json
sed -i 's|LEGACY_DRIFT_IA216|docs-app|g' /etc/keycloak/clients/docs.json
cat /etc/keycloak/clients/docs.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/docs.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA216`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
