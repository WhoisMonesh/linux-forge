```bash
grep -n 'LEGACY_DRIFT_DB070' /etc/mysql/mysql.conf.d/data.cnf
sed -i 's|LEGACY_DRIFT_DB070|# data|g' /etc/mysql/mysql.conf.d/data.cnf
cat /etc/mysql/mysql.conf.d/data.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/data.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB070`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
