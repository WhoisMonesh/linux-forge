```bash
grep -n 'LEGACY_DRIFT_ED087' /etc/dovecot/conf.d/90-crm.conf
sed -i 's|LEGACY_DRIFT_ED087|namespace crm|g' /etc/dovecot/conf.d/90-crm.conf
cat /etc/dovecot/conf.d/90-crm.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-crm.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED087`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
