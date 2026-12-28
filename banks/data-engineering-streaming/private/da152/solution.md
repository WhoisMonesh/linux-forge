```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/db.sql
{{ config(materialized='table') }}
SELECT * FROM raw.db_events;
EOF
```
