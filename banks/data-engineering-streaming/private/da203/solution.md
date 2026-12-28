```bash
grep -n 'LEGACY_DRIFT_DA203' /opt/data/clickhouse/cart.sql
sed -i 's|LEGACY_DRIFT_DA203|cart_logs|g' /opt/data/clickhouse/cart.sql
cat /opt/data/clickhouse/cart.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/cart.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA203`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
