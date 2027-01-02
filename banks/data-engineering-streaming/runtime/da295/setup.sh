#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/ha.json
{
  "name": "legacy_etl_v1_dag",
  "config": {
    "topic.prefix": "ha",
    "table.include.list": "public.ha"
  },
  "_meta": {
    "service": "debezium-connector-json-ha-c",
    "environment": "production",
    "changeId": "da295"
  }
}
EOF
