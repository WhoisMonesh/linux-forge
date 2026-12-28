```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/fw.sql
{{ config(materialized='table') }}
SELECT * FROM raw.fw_events;
EOF
```
