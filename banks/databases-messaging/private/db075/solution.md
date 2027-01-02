```bash
grep -n 'autovacuum_off' /etc/mysql/mysql.conf.d/events.cnf
sed -i 's|autovacuum_off|# events|g' /etc/mysql/mysql.conf.d/events.cnf
cat /etc/mysql/mysql.conf.d/events.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/events.cnf` contained a drifted/misconfigured value (`autovacuum_off`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
