```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/job.sql
{{ config(materialized='table') }}
SELECT * FROM raw.job_events;
EOF
```
