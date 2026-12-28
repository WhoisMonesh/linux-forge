```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/flow.sql
{{ config(materialized='table') }}
SELECT * FROM raw.flow_events;
EOF
```
