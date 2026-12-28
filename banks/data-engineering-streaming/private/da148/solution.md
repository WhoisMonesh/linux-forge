```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/core.sql
{{ config(materialized='table') }}
SELECT * FROM raw.core_events;
EOF
```
