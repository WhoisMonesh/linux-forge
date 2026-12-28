```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/auto.sql
{{ config(materialized='table') }}
SELECT * FROM raw.auto_events;
EOF
```
