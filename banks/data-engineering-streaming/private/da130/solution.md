```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/arch.sql
{{ config(materialized='table') }}
SELECT * FROM raw.arch_events;
EOF
```
