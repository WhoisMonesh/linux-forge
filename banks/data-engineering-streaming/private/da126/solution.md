```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/adm.sql
{{ config(materialized='table') }}
SELECT * FROM raw.adm_events;
EOF
```
