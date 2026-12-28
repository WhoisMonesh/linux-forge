```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/form.sql
{{ config(materialized='table') }}
SELECT * FROM raw.form_events;
EOF
```
