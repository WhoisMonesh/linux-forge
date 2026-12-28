```bash
grep -n 'LEGACY_DRIFT_IA039' /etc/ldap/ldif/flow.ldif
sed -i 's|LEGACY_DRIFT_IA039|uid=flow,ou=users|g' /etc/ldap/ldif/flow.ldif
cat /etc/ldap/ldif/flow.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/flow.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA039`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
