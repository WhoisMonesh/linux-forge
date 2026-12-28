```bash
grep -n 'LEGACY_DRIFT_DA141' /opt/data/dbt/models/cart.sql
sed -i 's|LEGACY_DRIFT_DA141|raw.cart_events|g' /opt/data/dbt/models/cart.sql
cat /opt/data/dbt/models/cart.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/cart.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA141`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
