```bash
grep -n 'LEGACY_DRIFT_DB096' /etc/mysql/mysql.conf.d/kiosk.cnf
sed -i 's|LEGACY_DRIFT_DB096|# kiosk|g' /etc/mysql/mysql.conf.d/kiosk.cnf
cat /etc/mysql/mysql.conf.d/kiosk.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/kiosk.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB096`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
