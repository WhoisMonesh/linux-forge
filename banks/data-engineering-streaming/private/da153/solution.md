```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/dns.sql
{{ config(materialized='table') }}
SELECT * FROM raw.dns_events;
EOF
```
