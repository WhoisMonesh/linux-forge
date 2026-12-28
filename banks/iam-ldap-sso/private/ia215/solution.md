```bash
grep -n 'LEGACY_DRIFT_IA215' /etc/keycloak/clients/dns.json
sed -i 's|LEGACY_DRIFT_IA215|dns-app|g' /etc/keycloak/clients/dns.json
cat /etc/keycloak/clients/dns.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/dns.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA215`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
