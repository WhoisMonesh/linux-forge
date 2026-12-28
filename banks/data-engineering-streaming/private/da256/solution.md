```bash
grep -n 'LEGACY_DRIFT_DA256' /opt/data/debezium/auto.json
sed -i 's|LEGACY_DRIFT_DA256|cdc-auto|g' /opt/data/debezium/auto.json
cat /opt/data/debezium/auto.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/auto.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA256`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
