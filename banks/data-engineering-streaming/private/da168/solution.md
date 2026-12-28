```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/gql.sql
{{ config(materialized='table') }}
SELECT * FROM raw.gql_events;
EOF
```
