#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/boot.json
{
  "name": "legacy_etl_v1_dag",
  "config": {
    "topic.prefix": "boot",
    "table.include.list": "public.boot"
  },
  "_meta": {
    "service": "debezium-connector-json-boot",
    "environment": "production",
    "changeId": "da261"
  }
}
EOF
