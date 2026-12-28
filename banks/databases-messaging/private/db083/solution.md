```bash
grep -n 'LEGACY_DRIFT_DB083' /etc/mysql/mysql.conf.d/fraud.cnf
sed -i 's|LEGACY_DRIFT_DB083|# fraud|g' /etc/mysql/mysql.conf.d/fraud.cnf
cat /etc/mysql/mysql.conf.d/fraud.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/fraud.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB083`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
