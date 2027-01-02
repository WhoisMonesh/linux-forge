```bash
grep -n 'autovacuum_off' /etc/mysql/mysql.conf.d/jobs.cnf
sed -i 's|autovacuum_off|# jobs|g' /etc/mysql/mysql.conf.d/jobs.cnf
cat /etc/mysql/mysql.conf.d/jobs.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/jobs.cnf` contained a drifted/misconfigured value (`autovacuum_off`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
