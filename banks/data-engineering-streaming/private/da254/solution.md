```bash
grep -n 'LEGACY_DRIFT_DA254' /opt/data/debezium/arch.json
sed -i 's|LEGACY_DRIFT_DA254|cdc-arch|g' /opt/data/debezium/arch.json
cat /opt/data/debezium/arch.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/arch.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA254`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
