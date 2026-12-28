```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/file.sql
{{ config(materialized='table') }}
SELECT * FROM raw.file_events;
EOF
```
