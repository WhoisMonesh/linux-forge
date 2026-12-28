```bash
grep -n 'LEGACY_DRIFT_IA048' /etc/ldap/ldif/hook.ldif
sed -i 's|LEGACY_DRIFT_IA048|uid=hook,ou=users|g' /etc/ldap/ldif/hook.ldif
cat /etc/ldap/ldif/hook.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/hook.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA048`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
