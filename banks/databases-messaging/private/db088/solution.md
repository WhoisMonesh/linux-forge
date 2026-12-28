```bash
grep -n 'LEGACY_DRIFT_DB088' /etc/mysql/mysql.conf.d/helpdesk.cnf
sed -i 's|LEGACY_DRIFT_DB088|# helpdesk|g' /etc/mysql/mysql.conf.d/helpdesk.cnf
cat /etc/mysql/mysql.conf.d/helpdesk.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/helpdesk.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB088`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
