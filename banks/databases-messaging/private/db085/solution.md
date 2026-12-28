```bash
grep -n 'LEGACY_DRIFT_DB085' /etc/mysql/mysql.conf.d/geo.cnf
sed -i 's|LEGACY_DRIFT_DB085|# geo|g' /etc/mysql/mysql.conf.d/geo.cnf
cat /etc/mysql/mysql.conf.d/geo.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/geo.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB085`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
