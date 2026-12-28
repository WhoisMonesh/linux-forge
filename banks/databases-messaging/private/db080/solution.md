```bash
grep -n 'LEGACY_DRIFT_DB080' /etc/mysql/mysql.conf.d/flags.cnf
sed -i 's|LEGACY_DRIFT_DB080|# flags|g' /etc/mysql/mysql.conf.d/flags.cnf
cat /etc/mysql/mysql.conf.d/flags.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/flags.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB080`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
