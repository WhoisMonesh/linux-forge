```bash
grep -n 'LEGACY_DRIFT_DA306' /opt/data/debezium/log.json
sed -i 's|LEGACY_DRIFT_DA306|cdc-log|g' /opt/data/debezium/log.json
cat /opt/data/debezium/log.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/log.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA306`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
