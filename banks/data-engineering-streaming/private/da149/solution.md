```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/crm.sql
{{ config(materialized='table') }}
SELECT * FROM raw.crm_events;
EOF
```
