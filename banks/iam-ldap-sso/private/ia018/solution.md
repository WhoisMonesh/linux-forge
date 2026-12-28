```bash
grep -n 'LEGACY_DRIFT_IA018' /etc/ldap/ldif/cdn.ldif
sed -i 's|LEGACY_DRIFT_IA018|uid=cdn,ou=users|g' /etc/ldap/ldif/cdn.ldif
cat /etc/ldap/ldif/cdn.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/cdn.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA018`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
