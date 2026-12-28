```bash
grep -n 'LEGACY_DRIFT_DA292' /opt/data/debezium/gql.json
sed -i 's|LEGACY_DRIFT_DA292|cdc-gql|g' /opt/data/debezium/gql.json
cat /opt/data/debezium/gql.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/gql.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA292`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
