```bash
grep -n 'LEGACY_DRIFT_DA270' /opt/data/debezium/cli.json
sed -i 's|LEGACY_DRIFT_DA270|cdc-cli|g' /opt/data/debezium/cli.json
cat /opt/data/debezium/cli.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/cli.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA270`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
