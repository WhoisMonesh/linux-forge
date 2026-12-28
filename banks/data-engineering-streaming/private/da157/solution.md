```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/evt.sql
{{ config(materialized='table') }}
SELECT * FROM raw.evt_events;
EOF
```
