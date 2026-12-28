```bash
grep -n 'LEGACY_DRIFT_DA249' /opt/data/debezium/acct.json
sed -i 's|LEGACY_DRIFT_DA249|cdc-acct|g' /opt/data/debezium/acct.json
cat /opt/data/debezium/acct.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/acct.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA249`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
