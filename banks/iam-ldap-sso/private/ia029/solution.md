```bash
grep -n 'LEGACY_DRIFT_IA029' /etc/ldap/ldif/dns.ldif
sed -i 's|LEGACY_DRIFT_IA029|uid=dns,ou=users|g' /etc/ldap/ldif/dns.ldif
cat /etc/ldap/ldif/dns.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/dns.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA029`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
