```bash
grep -n 'LEGACY_DRIFT_DB077' /etc/mysql/mysql.conf.d/feed.cnf
sed -i 's|LEGACY_DRIFT_DB077|# feed|g' /etc/mysql/mysql.conf.d/feed.cnf
cat /etc/mysql/mysql.conf.d/feed.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/feed.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB077`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
