```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/cert.sql
{{ config(materialized='table') }}
SELECT * FROM raw.cert_events;
EOF
```
