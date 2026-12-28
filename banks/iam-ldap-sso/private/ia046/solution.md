```bash
grep -n 'LEGACY_DRIFT_IA046' /etc/ldap/ldif/gw.ldif
sed -i 's|LEGACY_DRIFT_IA046|uid=gw,ou=users|g' /etc/ldap/ldif/gw.ldif
cat /etc/ldap/ldif/gw.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/gw.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA046`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
