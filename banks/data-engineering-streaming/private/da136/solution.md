```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/blob.sql
{{ config(materialized='table') }}
SELECT * FROM raw.blob_events;
EOF
```
