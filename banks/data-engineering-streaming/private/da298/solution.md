```bash
grep -n 'LEGACY_DRIFT_DA298' /opt/data/debezium/iam.json
sed -i 's|LEGACY_DRIFT_DA298|cdc-iam|g' /opt/data/debezium/iam.json
cat /opt/data/debezium/iam.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/iam.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA298`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
