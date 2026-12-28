```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/log.sql
{{ config(materialized='table') }}
SELECT * FROM raw.log_events;
EOF
```
