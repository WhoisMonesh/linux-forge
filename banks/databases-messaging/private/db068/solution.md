```bash
grep -n 'LEGACY_DRIFT_DB068' /etc/mysql/mysql.conf.d/crm.cnf
sed -i 's|LEGACY_DRIFT_DB068|# crm|g' /etc/mysql/mysql.conf.d/crm.cnf
cat /etc/mysql/mysql.conf.d/crm.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/crm.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB068`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
