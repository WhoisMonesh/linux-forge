```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/gw.sql
{{ config(materialized='table') }}
SELECT * FROM raw.gw_events;
EOF
```
