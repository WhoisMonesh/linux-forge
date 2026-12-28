```bash
grep -n 'LEGACY_DRIFT_IA052' /etc/ldap/ldif/img.ldif
sed -i 's|LEGACY_DRIFT_IA052|uid=img,ou=users|g' /etc/ldap/ldif/img.ldif
cat /etc/ldap/ldif/img.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/img.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA052`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
