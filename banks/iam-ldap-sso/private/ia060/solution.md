```bash
grep -n 'LEGACY_DRIFT_IA060' /etc/ldap/ldif/map.ldif
sed -i 's|LEGACY_DRIFT_IA060|uid=map,ou=users|g' /etc/ldap/ldif/map.ldif
cat /etc/ldap/ldif/map.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/map.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA060`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
