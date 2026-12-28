```bash
grep -n 'LEGACY_DRIFT_DB078' /etc/mysql/mysql.conf.d/files.cnf
sed -i 's|LEGACY_DRIFT_DB078|# files|g' /etc/mysql/mysql.conf.d/files.cnf
cat /etc/mysql/mysql.conf.d/files.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/files.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB078`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
