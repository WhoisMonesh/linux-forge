```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/docs.sql
{{ config(materialized='table') }}
SELECT * FROM raw.docs_events;
EOF
```
