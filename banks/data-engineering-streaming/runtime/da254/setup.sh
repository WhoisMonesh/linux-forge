#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/arch.json
{
  "name": "legacy_etl_v1_dag",
  "config": {
    "topic.prefix": "arch",
    "table.include.list": "public.arch"
  },
  "_meta": {
    "service": "debezium-connector-json-arch",
    "environment": "production",
    "changeId": "da254"
  }
}
EOF
