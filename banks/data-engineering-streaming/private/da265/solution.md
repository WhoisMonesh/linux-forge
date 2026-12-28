```bash
grep -n 'LEGACY_DRIFT_DA265' /opt/data/debezium/cart.json
sed -i 's|LEGACY_DRIFT_DA265|cdc-cart|g' /opt/data/debezium/cart.json
cat /opt/data/debezium/cart.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/cart.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA265`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
