```bash
grep -n 'LEGACY_DRIFT_DB086' /etc/mysql/mysql.conf.d/graphql.cnf
sed -i 's|LEGACY_DRIFT_DB086|# graphql|g' /etc/mysql/mysql.conf.d/graphql.cnf
cat /etc/mysql/mysql.conf.d/graphql.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/graphql.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB086`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
