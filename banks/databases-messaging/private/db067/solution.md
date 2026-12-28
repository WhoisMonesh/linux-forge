```bash
grep -n 'LEGACY_DRIFT_DB067' /etc/mysql/mysql.conf.d/config.cnf
sed -i 's|LEGACY_DRIFT_DB067|# config|g' /etc/mysql/mysql.conf.d/config.cnf
cat /etc/mysql/mysql.conf.d/config.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/config.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB067`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
