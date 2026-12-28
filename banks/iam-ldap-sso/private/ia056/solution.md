```bash
grep -n 'LEGACY_DRIFT_IA056' /etc/ldap/ldif/key.ldif
sed -i 's|LEGACY_DRIFT_IA056|uid=key,ou=users|g' /etc/ldap/ldif/key.ldif
cat /etc/ldap/ldif/key.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/key.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA056`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
