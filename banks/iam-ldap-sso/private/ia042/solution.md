```bash
grep -n 'LEGACY_DRIFT_IA042' /etc/ldap/ldif/geo.ldif
sed -i 's|LEGACY_DRIFT_IA042|uid=geo,ou=users|g' /etc/ldap/ldif/geo.ldif
cat /etc/ldap/ldif/geo.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/geo.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA042`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
