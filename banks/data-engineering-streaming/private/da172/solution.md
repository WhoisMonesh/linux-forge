```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/hook.sql
{{ config(materialized='table') }}
SELECT * FROM raw.hook_events;
EOF
```
