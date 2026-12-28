```bash
grep -n 'LEGACY_DRIFT_DB053' /etc/mysql/mysql.conf.d/analytics.cnf
sed -i 's|LEGACY_DRIFT_DB053|# analytics|g' /etc/mysql/mysql.conf.d/analytics.cnf
cat /etc/mysql/mysql.conf.d/analytics.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/analytics.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB053`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
