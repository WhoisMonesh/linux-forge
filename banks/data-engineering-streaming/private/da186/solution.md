```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/meta.sql
{{ config(materialized='table') }}
SELECT * FROM raw.meta_events;
EOF
```
