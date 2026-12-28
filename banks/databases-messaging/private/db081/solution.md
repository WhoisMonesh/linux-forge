```bash
grep -n 'LEGACY_DRIFT_DB081' /etc/mysql/mysql.conf.d/forms.cnf
sed -i 's|LEGACY_DRIFT_DB081|# forms|g' /etc/mysql/mysql.conf.d/forms.cnf
cat /etc/mysql/mysql.conf.d/forms.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/forms.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB081`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
