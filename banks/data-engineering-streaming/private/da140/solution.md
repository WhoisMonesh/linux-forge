```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/calc.sql
{{ config(materialized='table') }}
SELECT * FROM raw.calc_events;
EOF
```
