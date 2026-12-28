```bash
grep -n 'LEGACY_DRIFT_IA050' /etc/ldap/ldif/iam.ldif
sed -i 's|LEGACY_DRIFT_IA050|uid=iam,ou=users|g' /etc/ldap/ldif/iam.ldif
cat /etc/ldap/ldif/iam.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/iam.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA050`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
