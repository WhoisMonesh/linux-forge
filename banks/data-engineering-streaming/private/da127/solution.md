```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/alert.sql
{{ config(materialized='table') }}
SELECT * FROM raw.alert_events;
EOF
```
