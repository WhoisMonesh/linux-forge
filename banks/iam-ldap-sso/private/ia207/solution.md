```bash
grep -n 'LEGACY_DRIFT_IA207' /etc/keycloak/clients/ci.json
sed -i 's|LEGACY_DRIFT_IA207|ci-app|g' /etc/keycloak/clients/ci.json
cat /etc/keycloak/clients/ci.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/ci.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA207`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
