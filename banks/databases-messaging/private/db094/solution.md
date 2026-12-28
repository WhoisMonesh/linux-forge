```bash
grep -n 'LEGACY_DRIFT_DB094' /etc/mysql/mysql.conf.d/invoice.cnf
sed -i 's|LEGACY_DRIFT_DB094|# invoice|g' /etc/mysql/mysql.conf.d/invoice.cnf
cat /etc/mysql/mysql.conf.d/invoice.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/invoice.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB094`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
