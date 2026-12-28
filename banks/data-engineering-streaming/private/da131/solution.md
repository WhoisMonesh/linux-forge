```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/auth.sql
{{ config(materialized='table') }}
SELECT * FROM raw.auth_events;
EOF
```
