```bash
grep -n 'LEGACY_DRIFT_DA271' /opt/data/debezium/cms.json
sed -i 's|LEGACY_DRIFT_DA271|cdc-cms|g' /opt/data/debezium/cms.json
cat /opt/data/debezium/cms.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/cms.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA271`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
