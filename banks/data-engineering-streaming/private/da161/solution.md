```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/fin.sql
{{ config(materialized='table') }}
SELECT * FROM raw.fin_events;
EOF
```
