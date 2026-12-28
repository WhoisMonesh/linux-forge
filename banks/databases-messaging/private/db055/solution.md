```bash
grep -n 'LEGACY_DRIFT_DB055' /etc/mysql/mysql.conf.d/assets.cnf
sed -i 's|LEGACY_DRIFT_DB055|# assets|g' /etc/mysql/mysql.conf.d/assets.cnf
cat /etc/mysql/mysql.conf.d/assets.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/assets.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB055`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
