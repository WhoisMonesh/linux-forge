```bash
grep -n 'LEGACY_DRIFT_DB054' /etc/mysql/mysql.conf.d/api.cnf
sed -i 's|LEGACY_DRIFT_DB054|# api|g' /etc/mysql/mysql.conf.d/api.cnf
cat /etc/mysql/mysql.conf.d/api.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/api.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB054`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
