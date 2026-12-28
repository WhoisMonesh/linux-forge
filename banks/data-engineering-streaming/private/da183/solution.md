```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/mail.sql
{{ config(materialized='table') }}
SELECT * FROM raw.mail_events;
EOF
```
