```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/bak.sql
{{ config(materialized='table') }}
SELECT * FROM raw.bak_events;
EOF
```
