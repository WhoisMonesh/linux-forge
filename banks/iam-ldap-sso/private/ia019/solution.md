```bash
grep -n 'LEGACY_DRIFT_IA019' /etc/ldap/ldif/cert.ldif
sed -i 's|LEGACY_DRIFT_IA019|uid=cert,ou=users|g' /etc/ldap/ldif/cert.ldif
cat /etc/ldap/ldif/cert.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/cert.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA019`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
