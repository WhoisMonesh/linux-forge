```bash
grep -n 'LEGACY_DRIFT_DB093' /etc/mysql/mysql.conf.d/inventory.cnf
sed -i 's|LEGACY_DRIFT_DB093|# inventory|g' /etc/mysql/mysql.conf.d/inventory.cnf
cat /etc/mysql/mysql.conf.d/inventory.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/inventory.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB093`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
