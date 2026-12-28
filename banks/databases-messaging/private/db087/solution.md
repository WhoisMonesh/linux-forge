```bash
grep -n 'LEGACY_DRIFT_DB087' /etc/mysql/mysql.conf.d/grpc.cnf
sed -i 's|LEGACY_DRIFT_DB087|# grpc|g' /etc/mysql/mysql.conf.d/grpc.cnf
cat /etc/mysql/mysql.conf.d/grpc.cnf
```

**Root cause & fix:** The pre-staged file `/etc/mysql/mysql.conf.d/grpc.cnf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB087`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
