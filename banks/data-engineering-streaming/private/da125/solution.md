```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/acct.sql
{{ config(materialized='table') }}
SELECT * FROM raw.acct_events;
EOF
```
