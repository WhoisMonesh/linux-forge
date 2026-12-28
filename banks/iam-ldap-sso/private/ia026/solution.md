```bash
grep -n 'LEGACY_DRIFT_IA026' /etc/ldap/ldif/cron.ldif
sed -i 's|LEGACY_DRIFT_IA026|uid=cron,ou=users|g' /etc/ldap/ldif/cron.ldif
cat /etc/ldap/ldif/cron.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/cron.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA026`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
