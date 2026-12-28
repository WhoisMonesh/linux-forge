```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/api.sql
{{ config(materialized='table') }}
SELECT * FROM raw.api_events;
EOF
```
