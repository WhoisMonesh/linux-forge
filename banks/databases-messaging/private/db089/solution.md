```bash
grep -n 'LEGACY_DRIFT_DB089' /etc/mysql/mysql.conf.d/hr.cnf
sed -i 's|LEGACY_DRIFT_DB089|# hr|g' /etc/mysql/mysql.conf.d/hr.cnf
cat /etc/mysql/mysql.conf.d/hr.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/hr.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB089`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
