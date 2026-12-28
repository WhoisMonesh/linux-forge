```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/inv.sql
{{ config(materialized='table') }}
SELECT * FROM raw.inv_events;
EOF
```
