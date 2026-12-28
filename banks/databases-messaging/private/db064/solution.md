```bash
grep -n 'LEGACY_DRIFT_DB064' /etc/mysql/mysql.conf.d/chat.cnf
sed -i 's|LEGACY_DRIFT_DB064|# chat|g' /etc/mysql/mysql.conf.d/chat.cnf
cat /etc/mysql/mysql.conf.d/chat.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/chat.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB064`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
