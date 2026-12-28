```bash
grep -n 'LEGACY_DRIFT_DB097' /etc/mysql/mysql.conf.d/ledger.cnf
sed -i 's|LEGACY_DRIFT_DB097|# ledger|g' /etc/mysql/mysql.conf.d/ledger.cnf
cat /etc/mysql/mysql.conf.d/ledger.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/ledger.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB097`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
