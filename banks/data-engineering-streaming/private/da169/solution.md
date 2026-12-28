```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/grpc.sql
{{ config(materialized='table') }}
SELECT * FROM raw.grpc_events;
EOF
```
