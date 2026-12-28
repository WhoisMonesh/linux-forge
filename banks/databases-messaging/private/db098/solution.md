```bash
grep -n 'LEGACY_DRIFT_DB098' /etc/mysql/mysql.conf.d/legal.cnf
sed -i 's|LEGACY_DRIFT_DB098|# legal|g' /etc/mysql/mysql.conf.d/legal.cnf
cat /etc/mysql/mysql.conf.d/legal.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/legal.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB098`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
