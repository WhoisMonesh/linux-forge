#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/map.json
{
  "name": "LEGACY_DRIFT_DA308",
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
