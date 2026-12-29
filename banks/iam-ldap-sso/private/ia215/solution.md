```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/dns.json
sed -i 's|cn=old_entry|dns-app|g' /etc/keycloak/clients/dns.json
cat /etc/keycloak/clients/dns.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/dns.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
