```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/ci.sql
{{ config(materialized='table') }}
SELECT * FROM raw.ci_events;
EOF
```
