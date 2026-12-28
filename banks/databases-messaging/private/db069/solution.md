```bash
grep -n 'LEGACY_DRIFT_DB069' /etc/mysql/mysql.conf.d/dashboard.cnf
sed -i 's|LEGACY_DRIFT_DB069|# dashboard|g' /etc/mysql/mysql.conf.d/dashboard.cnf
cat /etc/mysql/mysql.conf.d/dashboard.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/dashboard.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB069`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
