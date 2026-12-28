```bash
grep -n 'LEGACY_DRIFT_DB099' /etc/mysql/mysql.conf.d/links.cnf
sed -i 's|LEGACY_DRIFT_DB099|# links|g' /etc/mysql/mysql.conf.d/links.cnf
cat /etc/mysql/mysql.conf.d/links.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/links.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB099`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
