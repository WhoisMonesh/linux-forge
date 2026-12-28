```bash
grep -n 'LEGACY_DRIFT_DB100' /etc/mysql/mysql.conf.d/loyalty.cnf
sed -i 's|LEGACY_DRIFT_DB100|# loyalty|g' /etc/mysql/mysql.conf.d/loyalty.cnf
cat /etc/mysql/mysql.conf.d/loyalty.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/loyalty.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB100`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
