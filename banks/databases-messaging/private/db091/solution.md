```bash
grep -n 'LEGACY_DRIFT_DB091' /etc/mysql/mysql.conf.d/images.cnf
sed -i 's|LEGACY_DRIFT_DB091|# images|g' /etc/mysql/mysql.conf.d/images.cnf
cat /etc/mysql/mysql.conf.d/images.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/images.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB091`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
