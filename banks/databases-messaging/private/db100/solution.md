```bash
grep -n 'deprecated_db_param' /etc/mysql/mysql.conf.d/loyalty.cnf
sed -i 's|deprecated_db_param|# loyalty|g' /etc/mysql/mysql.conf.d/loyalty.cnf
cat /etc/mysql/mysql.conf.d/loyalty.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/loyalty.cnf` contained a drifted/misconfigured value (`deprecated_db_param`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
