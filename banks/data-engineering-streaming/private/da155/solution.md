```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/edge.sql
{{ config(materialized='table') }}
SELECT * FROM raw.edge_events;
EOF
```
