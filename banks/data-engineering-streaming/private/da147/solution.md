```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/cms.sql
{{ config(materialized='table') }}
SELECT * FROM raw.cms_events;
EOF
```
