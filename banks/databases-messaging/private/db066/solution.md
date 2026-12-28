```bash
grep -n 'LEGACY_DRIFT_DB066' /etc/mysql/mysql.conf.d/cms.cnf
sed -i 's|LEGACY_DRIFT_DB066|# cms|g' /etc/mysql/mysql.conf.d/cms.cnf
cat /etc/mysql/mysql.conf.d/cms.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/cms.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB066`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
