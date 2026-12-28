```bash
grep -n 'LEGACY_DRIFT_DB062' /etc/mysql/mysql.conf.d/catalog.cnf
sed -i 's|LEGACY_DRIFT_DB062|# catalog|g' /etc/mysql/mysql.conf.d/catalog.cnf
cat /etc/mysql/mysql.conf.d/catalog.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/catalog.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB062`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
