```bash
grep -n 'LEGACY_DRIFT_IA201' /etc/keycloak/clients/cache.json
sed -i 's|LEGACY_DRIFT_IA201|cache-app|g' /etc/keycloak/clients/cache.json
cat /etc/keycloak/clients/cache.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/cache.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA201`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
