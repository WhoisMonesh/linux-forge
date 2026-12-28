```bash
grep -n 'LEGACY_DRIFT_IA061' /etc/ldap/ldif/mesh.ldif
sed -i 's|LEGACY_DRIFT_IA061|uid=mesh,ou=users|g' /etc/ldap/ldif/mesh.ldif
cat /etc/ldap/ldif/mesh.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/mesh.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA061`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
