```bash
grep -n 'LEGACY_DRIFT_DB092' /etc/mysql/mysql.conf.d/ingest.cnf
sed -i 's|LEGACY_DRIFT_DB092|# ingest|g' /etc/mysql/mysql.conf.d/ingest.cnf
cat /etc/mysql/mysql.conf.d/ingest.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/ingest.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB092`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
