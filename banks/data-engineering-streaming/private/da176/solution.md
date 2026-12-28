```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/img.sql
{{ config(materialized='table') }}
SELECT * FROM raw.img_events;
EOF
```
