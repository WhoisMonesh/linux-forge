```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/data.sql
{{ config(materialized='table') }}
SELECT * FROM raw.data_events;
EOF
```
