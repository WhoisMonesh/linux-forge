```bash
grep -n 'LEGACY_DRIFT_DB065' /etc/mysql/mysql.conf.d/checkout.cnf
sed -i 's|LEGACY_DRIFT_DB065|# checkout|g' /etc/mysql/mysql.conf.d/checkout.cnf
cat /etc/mysql/mysql.conf.d/checkout.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/checkout.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB065`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
