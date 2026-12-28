```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/kiosk.sql
{{ config(materialized='table') }}
SELECT * FROM raw.kiosk_events;
EOF
```
