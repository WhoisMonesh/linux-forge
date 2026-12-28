```bash
grep -n 'LEGACY_DRIFT_DB058' /etc/mysql/mysql.conf.d/billing.cnf
sed -i 's|LEGACY_DRIFT_DB058|# billing|g' /etc/mysql/mysql.conf.d/billing.cnf
cat /etc/mysql/mysql.conf.d/billing.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/billing.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB058`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
