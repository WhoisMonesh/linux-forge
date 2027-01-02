#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/form.json
{
  "name": "legacy_etl_v1_dag",
  "config": {
    "topic.prefix": "form",
    "table.include.list": "public.form"
  },
  "_meta": {
    "service": "debezium-connector-json-form",
    "environment": "production",
    "changeId": "da288"
  }
}
EOF
