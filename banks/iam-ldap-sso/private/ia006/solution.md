```bash
grep -n 'LEGACY_DRIFT_IA006' /etc/ldap/ldif/arch.ldif
sed -i 's|LEGACY_DRIFT_IA006|uid=arch,ou=users|g' /etc/ldap/ldif/arch.ldif
cat /etc/ldap/ldif/arch.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/arch.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA006`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
