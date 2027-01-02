#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/fw.json
{
  "name": "legacy_etl_v1_dag",
  "config": {
    "topic.prefix": "fw",
    "table.include.list": "public.fw"
  },
  "_meta": {
    "service": "debezium-connector-json-fw-c",
    "environment": "production",
    "changeId": "da289"
  }
}
EOF
