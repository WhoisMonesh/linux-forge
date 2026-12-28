```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/bus.sql
{{ config(materialized='table') }}
SELECT * FROM raw.bus_events;
EOF
```
