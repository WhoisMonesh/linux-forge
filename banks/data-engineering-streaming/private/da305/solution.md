```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/kiosk.json
sed -i 's|old_pipeline_dag|cdc-kiosk|g' /opt/data/debezium/kiosk.json
cat /opt/data/debezium/kiosk.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/kiosk.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
