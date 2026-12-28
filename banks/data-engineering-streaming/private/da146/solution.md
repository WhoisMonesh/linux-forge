```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/cli.sql
{{ config(materialized='table') }}
SELECT * FROM raw.cli_events;
EOF
```
