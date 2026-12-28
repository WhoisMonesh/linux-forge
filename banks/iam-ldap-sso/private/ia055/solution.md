```bash
grep -n 'LEGACY_DRIFT_IA055' /etc/ldap/ldif/job.ldif
sed -i 's|LEGACY_DRIFT_IA055|uid=job,ou=users|g' /etc/ldap/ldif/job.ldif
cat /etc/ldap/ldif/job.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/job.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA055`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
