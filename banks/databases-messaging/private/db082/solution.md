```bash
grep -n 'LEGACY_DRIFT_DB082' /etc/mysql/mysql.conf.d/forum.cnf
sed -i 's|LEGACY_DRIFT_DB082|# forum|g' /etc/mysql/mysql.conf.d/forum.cnf
cat /etc/mysql/mysql.conf.d/forum.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/forum.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB082`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
