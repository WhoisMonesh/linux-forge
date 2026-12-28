```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/exp.sql
{{ config(materialized='table') }}
SELECT * FROM raw.exp_events;
EOF
```
