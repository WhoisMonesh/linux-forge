```bash
grep -n 'LEGACY_DRIFT_DA268' /opt/data/debezium/chat.json
sed -i 's|LEGACY_DRIFT_DA268|cdc-chat|g' /opt/data/debezium/chat.json
cat /opt/data/debezium/chat.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/chat.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA268`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
