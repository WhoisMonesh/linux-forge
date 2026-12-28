```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/chat.sql
{{ config(materialized='table') }}
SELECT * FROM raw.chat_events;
EOF
```
