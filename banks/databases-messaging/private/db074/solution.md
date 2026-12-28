```bash
grep -n 'LEGACY_DRIFT_DB074' /etc/mysql/mysql.conf.d/erp.cnf
sed -i 's|LEGACY_DRIFT_DB074|# erp|g' /etc/mysql/mysql.conf.d/erp.cnf
cat /etc/mysql/mysql.conf.d/erp.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/erp.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB074`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
