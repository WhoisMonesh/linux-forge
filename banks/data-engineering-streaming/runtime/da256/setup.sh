#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/auto.json
{
  "name": "legacy_etl_v1_dag",
  "config": {
    "topic.prefix": "auto",
    "table.include.list": "public.auto"
  },
  "_meta": {
    "service": "debezium-connector-json-auto",
    "environment": "production",
    "changeId": "da256"
  }
}
EOF
