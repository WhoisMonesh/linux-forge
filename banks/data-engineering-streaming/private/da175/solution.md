```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/idx.sql
{{ config(materialized='table') }}
SELECT * FROM raw.idx_events;
EOF
```
