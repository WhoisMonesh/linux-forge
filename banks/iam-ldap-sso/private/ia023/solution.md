```bash
grep -n 'LEGACY_DRIFT_IA023' /etc/ldap/ldif/cms.ldif
sed -i 's|LEGACY_DRIFT_IA023|uid=cms,ou=users|g' /etc/ldap/ldif/cms.ldif
cat /etc/ldap/ldif/cms.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/cms.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA023`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
