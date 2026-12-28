```bash
grep -n 'LEGACY_DRIFT_DB071' /etc/mysql/mysql.conf.d/docs.cnf
sed -i 's|LEGACY_DRIFT_DB071|# docs|g' /etc/mysql/mysql.conf.d/docs.cnf
cat /etc/mysql/mysql.conf.d/docs.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/docs.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB071`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
