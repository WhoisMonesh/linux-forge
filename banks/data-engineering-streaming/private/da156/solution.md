```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/etl.sql
{{ config(materialized='table') }}
SELECT * FROM raw.etl_events;
EOF
```
