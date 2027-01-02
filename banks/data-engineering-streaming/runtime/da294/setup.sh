#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/gw.json
{
  "name": "legacy_etl_v1_dag",
  "config": {
    "topic.prefix": "gw",
    "table.include.list": "public.gw"
  },
  "_meta": {
    "service": "debezium-connector-json-gw-c",
    "environment": "production",
    "changeId": "da294"
  }
}
EOF
