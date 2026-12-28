```bash
grep -n 'LEGACY_DRIFT_IA224' /etc/keycloak/clients/flag.json
sed -i 's|LEGACY_DRIFT_IA224|flag-app|g' /etc/keycloak/clients/flag.json
cat /etc/keycloak/clients/flag.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/flag.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA224`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
