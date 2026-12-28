```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/cache.sql
{{ config(materialized='table') }}
SELECT * FROM raw.cache_events;
EOF
```
