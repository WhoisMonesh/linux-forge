```bash
grep -n 'LEGACY_DRIFT_IA205' /etc/keycloak/clients/cert.json
sed -i 's|LEGACY_DRIFT_IA205|cert-app|g' /etc/keycloak/clients/cert.json
cat /etc/keycloak/clients/cert.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/cert.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA205`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
