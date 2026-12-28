```bash
grep -n 'LEGACY_DRIFT_DB059' /etc/mysql/mysql.conf.d/blog.cnf
sed -i 's|LEGACY_DRIFT_DB059|# blog|g' /etc/mysql/mysql.conf.d/blog.cnf
cat /etc/mysql/mysql.conf.d/blog.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/blog.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB059`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
