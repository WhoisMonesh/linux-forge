```bash
grep -n 'LEGACY_DRIFT_DB073' /etc/mysql/mysql.conf.d/email.cnf
sed -i 's|LEGACY_DRIFT_DB073|# email|g' /etc/mysql/mysql.conf.d/email.cnf
cat /etc/mysql/mysql.conf.d/email.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/email.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB073`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
