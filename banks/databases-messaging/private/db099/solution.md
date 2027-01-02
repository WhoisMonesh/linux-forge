```bash
grep -n 'autovacuum_off' /etc/mysql/mysql.conf.d/links.cnf
sed -i 's|autovacuum_off|# links|g' /etc/mysql/mysql.conf.d/links.cnf
cat /etc/mysql/mysql.conf.d/links.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/links.cnf` contained a drifted/misconfigured value (`autovacuum_off`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
