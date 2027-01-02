#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/map.json
{
  "name": "legacy_etl_v1_dag",
  "config": {
    "topic.prefix": "map",
    "table.include.list": "public.map"
  },
  "_meta": {
    "service": "debezium-connector-json-map-",
    "environment": "production",
    "changeId": "da308"
  }
}
EOF
