```bash
grep -n 'LEGACY_DRIFT_DB060' /etc/mysql/mysql.conf.d/booking.cnf
sed -i 's|LEGACY_DRIFT_DB060|# booking|g' /etc/mysql/mysql.conf.d/booking.cnf
cat /etc/mysql/mysql.conf.d/booking.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/booking.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB060`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
