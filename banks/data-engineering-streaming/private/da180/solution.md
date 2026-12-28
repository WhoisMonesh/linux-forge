```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/key.sql
{{ config(materialized='table') }}
SELECT * FROM raw.key_events;
EOF
```
