```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/fed.sql
{{ config(materialized='table') }}
SELECT * FROM raw.fed_events;
EOF
```
