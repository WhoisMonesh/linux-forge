#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/kiosk.json
{
  "name": "legacy_etl_v1_dag",
  "config": {
    "topic.prefix": "kiosk",
    "table.include.list": "public.kiosk"
  },
  "_meta": {
    "service": "debezium-connector-json-kios",
    "environment": "production",
    "changeId": "da305"
  }
}
EOF
