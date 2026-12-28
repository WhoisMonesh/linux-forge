```bash
grep -n 'LEGACY_DRIFT_DA289' /opt/data/debezium/fw.json
sed -i 's|LEGACY_DRIFT_DA289|cdc-fw|g' /opt/data/debezium/fw.json
cat /opt/data/debezium/fw.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/fw.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA289`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
