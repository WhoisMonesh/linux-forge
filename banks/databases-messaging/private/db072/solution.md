```bash
grep -n 'LEGACY_DRIFT_DB072' /etc/mysql/mysql.conf.d/downloads.cnf
sed -i 's|LEGACY_DRIFT_DB072|# downloads|g' /etc/mysql/mysql.conf.d/downloads.cnf
cat /etc/mysql/mysql.conf.d/downloads.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/downloads.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB072`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
