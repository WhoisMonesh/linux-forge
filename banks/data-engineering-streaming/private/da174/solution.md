```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/iam.sql
{{ config(materialized='table') }}
SELECT * FROM raw.iam_events;
EOF
```
