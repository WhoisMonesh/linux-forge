```bash
grep -n 'LEGACY_DRIFT_DB052' /etc/mysql/mysql.conf.d/admin.cnf
sed -i 's|LEGACY_DRIFT_DB052|# admin|g' /etc/mysql/mysql.conf.d/admin.cnf
cat /etc/mysql/mysql.conf.d/admin.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/admin.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB052`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
