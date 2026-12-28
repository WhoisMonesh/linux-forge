```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/boot.sql
{{ config(materialized='table') }}
SELECT * FROM raw.boot_events;
EOF
```
