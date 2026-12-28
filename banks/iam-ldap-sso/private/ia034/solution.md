```bash
grep -n 'LEGACY_DRIFT_IA034' /etc/ldap/ldif/exp.ldif
sed -i 's|LEGACY_DRIFT_IA034|uid=exp,ou=users|g' /etc/ldap/ldif/exp.ldif
cat /etc/ldap/ldif/exp.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/exp.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA034`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
