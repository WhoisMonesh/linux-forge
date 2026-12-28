```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/ing.sql
{{ config(materialized='table') }}
SELECT * FROM raw.ing_events;
EOF
```
