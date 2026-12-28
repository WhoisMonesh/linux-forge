```bash
grep -n 'LEGACY_DRIFT_DB057' /etc/mysql/mysql.conf.d/auth.cnf
sed -i 's|LEGACY_DRIFT_DB057|# auth|g' /etc/mysql/mysql.conf.d/auth.cnf
cat /etc/mysql/mysql.conf.d/auth.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/auth.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB057`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
