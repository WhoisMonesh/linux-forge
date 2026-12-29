```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/cart.json
sed -i 's|old_pipeline_dag|cdc-cart|g' /opt/data/debezium/cart.json
cat /opt/data/debezium/cart.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/cart.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
