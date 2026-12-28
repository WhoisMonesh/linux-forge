```bash
grep -n 'LEGACY_DRIFT_IA043' /etc/ldap/ldif/git.ldif
sed -i 's|LEGACY_DRIFT_IA043|uid=git,ou=users|g' /etc/ldap/ldif/git.ldif
cat /etc/ldap/ldif/git.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/git.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA043`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
