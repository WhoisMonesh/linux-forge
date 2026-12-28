```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/hr.sql
{{ config(materialized='table') }}
SELECT * FROM raw.hr_events;
EOF
```
