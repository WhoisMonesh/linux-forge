```bash
grep -n 'LEGACY_DRIFT_IA227' /etc/keycloak/clients/fw.json
sed -i 's|LEGACY_DRIFT_IA227|fw-app|g' /etc/keycloak/clients/fw.json
cat /etc/keycloak/clients/fw.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/fw.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA227`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
