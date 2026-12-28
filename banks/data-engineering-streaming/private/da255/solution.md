```bash
grep -n 'LEGACY_DRIFT_DA255' /opt/data/debezium/auth.json
sed -i 's|LEGACY_DRIFT_DA255|cdc-auth|g' /opt/data/debezium/auth.json
cat /opt/data/debezium/auth.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/auth.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA255`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
