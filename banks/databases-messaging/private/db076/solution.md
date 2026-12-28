```bash
grep -n 'LEGACY_DRIFT_DB076' /etc/mysql/mysql.conf.d/export.cnf
sed -i 's|LEGACY_DRIFT_DB076|# export|g' /etc/mysql/mysql.conf.d/export.cnf
cat /etc/mysql/mysql.conf.d/export.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/export.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB076`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
