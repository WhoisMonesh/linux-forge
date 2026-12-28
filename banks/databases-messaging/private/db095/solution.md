```bash
grep -n 'LEGACY_DRIFT_DB095' /etc/mysql/mysql.conf.d/jobs.cnf
sed -i 's|LEGACY_DRIFT_DB095|# jobs|g' /etc/mysql/mysql.conf.d/jobs.cnf
cat /etc/mysql/mysql.conf.d/jobs.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/jobs.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB095`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
