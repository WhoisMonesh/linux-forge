```bash
grep -n 'LEGACY_DRIFT_DB051' /etc/mysql/mysql.conf.d/accounts.cnf
sed -i 's|LEGACY_DRIFT_DB051|# accounts|g' /etc/mysql/mysql.conf.d/accounts.cnf
cat /etc/mysql/mysql.conf.d/accounts.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/accounts.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB051`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
