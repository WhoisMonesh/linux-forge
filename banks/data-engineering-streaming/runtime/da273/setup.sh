#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/crm.json
{
  "name": "legacy_etl_v1_dag",
  "config": {
    "topic.prefix": "crm",
    "table.include.list": "public.crm"
  },
  "_meta": {
    "service": "debezium-connector-json-crm-",
    "environment": "production",
    "changeId": "da273"
  }
}
EOF
