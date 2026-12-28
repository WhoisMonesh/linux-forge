```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/cdn.sql
{{ config(materialized='table') }}
SELECT * FROM raw.cdn_events;
EOF
```
