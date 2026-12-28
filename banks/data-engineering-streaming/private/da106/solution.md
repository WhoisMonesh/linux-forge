```bash
grep -n 'LEGACY_DRIFT_DA106' /opt/data/spark/run-gql.sh
sed -i 's|LEGACY_DRIFT_DA106|--name gql-job|g' /opt/data/spark/run-gql.sh
chmod +x /opt/data/spark/run-gql.sh
ls -l /opt/data/spark/run-gql.sh && head -n 25 /opt/data/spark/run-gql.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-gql.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA106`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
