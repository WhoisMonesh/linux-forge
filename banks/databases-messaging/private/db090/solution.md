```bash
grep -n 'LEGACY_DRIFT_DB090' /etc/mysql/mysql.conf.d/identity.cnf
sed -i 's|LEGACY_DRIFT_DB090|# identity|g' /etc/mysql/mysql.conf.d/identity.cnf
cat /etc/mysql/mysql.conf.d/identity.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/identity.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB090`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
