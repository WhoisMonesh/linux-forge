```bash
grep -n 'LEGACY_DRIFT_IA020' /etc/ldap/ldif/chat.ldif
sed -i 's|LEGACY_DRIFT_IA020|uid=chat,ou=users|g' /etc/ldap/ldif/chat.ldif
cat /etc/ldap/ldif/chat.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/chat.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA020`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
