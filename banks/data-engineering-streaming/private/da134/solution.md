```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/batch.sql
{{ config(materialized='table') }}
SELECT * FROM raw.batch_events;
EOF
```
