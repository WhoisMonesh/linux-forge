```bash
grep -n 'LEGACY_DRIFT_IA059' /etc/ldap/ldif/mail.ldif
sed -i 's|LEGACY_DRIFT_IA059|uid=mail,ou=users|g' /etc/ldap/ldif/mail.ldif
cat /etc/ldap/ldif/mail.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/mail.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA059`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
