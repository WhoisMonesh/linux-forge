```bash
grep -n 'LEGACY_DRIFT_DB056' /etc/mysql/mysql.conf.d/audit.cnf
sed -i 's|LEGACY_DRIFT_DB056|# audit|g' /etc/mysql/mysql.conf.d/audit.cnf
cat /etc/mysql/mysql.conf.d/audit.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/audit.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB056`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
