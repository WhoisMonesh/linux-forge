```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/geo.sql
{{ config(materialized='table') }}
SELECT * FROM raw.geo_events;
EOF
```
