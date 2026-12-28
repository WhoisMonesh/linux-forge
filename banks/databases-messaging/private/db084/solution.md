```bash
grep -n 'LEGACY_DRIFT_DB084' /etc/mysql/mysql.conf.d/gateway.cnf
sed -i 's|LEGACY_DRIFT_DB084|# gateway|g' /etc/mysql/mysql.conf.d/gateway.cnf
cat /etc/mysql/mysql.conf.d/gateway.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/gateway.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB084`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
