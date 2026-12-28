```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/bill.sql
{{ config(materialized='table') }}
SELECT * FROM raw.bill_events;
EOF
```
