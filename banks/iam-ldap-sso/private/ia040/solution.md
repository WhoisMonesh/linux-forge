```bash
grep -n 'LEGACY_DRIFT_IA040' /etc/ldap/ldif/form.ldif
sed -i 's|LEGACY_DRIFT_IA040|uid=form,ou=users|g' /etc/ldap/ldif/form.ldif
cat /etc/ldap/ldif/form.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/form.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA040`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
