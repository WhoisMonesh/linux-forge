```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/cart.sql
{{ config(materialized='table') }}
SELECT * FROM raw.cart_events;
EOF
```
