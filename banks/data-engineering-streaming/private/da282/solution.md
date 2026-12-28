```bash
grep -n 'LEGACY_DRIFT_DA282' /opt/data/debezium/exp.json
sed -i 's|LEGACY_DRIFT_DA282|cdc-exp|g' /opt/data/debezium/exp.json
cat /opt/data/debezium/exp.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/exp.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA282`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
