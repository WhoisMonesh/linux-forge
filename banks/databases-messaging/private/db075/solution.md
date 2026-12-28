```bash
grep -n 'LEGACY_DRIFT_DB075' /etc/mysql/mysql.conf.d/events.cnf
sed -i 's|LEGACY_DRIFT_DB075|# events|g' /etc/mysql/mysql.conf.d/events.cnf
cat /etc/mysql/mysql.conf.d/events.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/events.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB075`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
