```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/app.sql
{{ config(materialized='table') }}
SELECT * FROM raw.app_events;
EOF
```
