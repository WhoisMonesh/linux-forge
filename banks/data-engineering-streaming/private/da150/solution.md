```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/cron.sql
{{ config(materialized='table') }}
SELECT * FROM raw.cron_events;
EOF
```
