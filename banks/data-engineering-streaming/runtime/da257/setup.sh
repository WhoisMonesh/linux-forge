#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/bak.json
{
  "name": "legacy_etl_v1_dag",
  "config": {
    "topic.prefix": "bak",
    "table.include.list": "public.bak"
  },
  "_meta": {
    "service": "debezium-connector-json-bak-",
    "environment": "production",
    "changeId": "da257"
  }
}
EOF
