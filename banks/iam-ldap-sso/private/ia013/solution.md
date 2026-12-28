```bash
grep -n 'LEGACY_DRIFT_IA013' /etc/ldap/ldif/boot.ldif
sed -i 's|LEGACY_DRIFT_IA013|uid=boot,ou=users|g' /etc/ldap/ldif/boot.ldif
cat /etc/ldap/ldif/boot.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/boot.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA013`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
