```bash
grep -n 'LEGACY_DRIFT_IA033' /etc/ldap/ldif/evt.ldif
sed -i 's|LEGACY_DRIFT_IA033|uid=evt,ou=users|g' /etc/ldap/ldif/evt.ldif
cat /etc/ldap/ldif/evt.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/evt.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA033`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
