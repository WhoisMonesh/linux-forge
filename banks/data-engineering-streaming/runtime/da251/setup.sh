#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/alert.json
{
  "name": "legacy_etl_v1_dag",
  "config": {
    "topic.prefix": "alert",
    "table.include.list": "public.alert"
  },
  "_meta": {
    "service": "debezium-connector-json-aler",
    "environment": "production",
    "changeId": "da251"
  }
}
EOF
