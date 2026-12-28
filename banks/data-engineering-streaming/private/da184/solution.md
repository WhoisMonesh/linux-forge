```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/map.sql
{{ config(materialized='table') }}
SELECT * FROM raw.map_events;
EOF
```
