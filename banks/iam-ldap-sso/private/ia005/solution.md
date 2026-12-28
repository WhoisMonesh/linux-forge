```bash
grep -n 'LEGACY_DRIFT_IA005' /etc/ldap/ldif/app.ldif
sed -i 's|LEGACY_DRIFT_IA005|uid=app,ou=users|g' /etc/ldap/ldif/app.ldif
cat /etc/ldap/ldif/app.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/app.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA005`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
