```bash
grep -n 'deprecated_db_param' /etc/mysql/mysql.conf.d/cms.cnf
sed -i 's|deprecated_db_param|# cms|g' /etc/mysql/mysql.conf.d/cms.cnf
cat /etc/mysql/mysql.conf.d/cms.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/cms.cnf` contained a drifted/misconfigured value (`deprecated_db_param`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
