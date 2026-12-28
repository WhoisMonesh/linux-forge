```bash
grep -n 'LEGACY_DRIFT_DB061' /etc/mysql/mysql.conf.d/cart.cnf
sed -i 's|LEGACY_DRIFT_DB061|# cart|g' /etc/mysql/mysql.conf.d/cart.cnf
cat /etc/mysql/mysql.conf.d/cart.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/cart.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB061`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
