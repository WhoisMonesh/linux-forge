```bash
grep -n 'LEGACY_DRIFT_IA011' /etc/ldap/ldif/bill.ldif
sed -i 's|LEGACY_DRIFT_IA011|uid=bill,ou=users|g' /etc/ldap/ldif/bill.ldif
cat /etc/ldap/ldif/bill.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/bill.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA011`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
