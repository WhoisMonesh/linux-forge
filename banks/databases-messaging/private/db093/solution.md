```bash
grep -n 'deprecated_db_param' /etc/mysql/mysql.conf.d/inventory.cnf
sed -i 's|deprecated_db_param|# inventory|g' /etc/mysql/mysql.conf.d/inventory.cnf
cat /etc/mysql/mysql.conf.d/inventory.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/inventory.cnf` contained a drifted/misconfigured value (`deprecated_db_param`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
