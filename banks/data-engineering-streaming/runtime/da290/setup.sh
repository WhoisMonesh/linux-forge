#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/geo.json
{
  "name": "LEGACY_DRIFT_DA290",
  "config": {
    "topic.prefix": "geo",
    "table.include.list": "public.geo"
  },
  "_meta": {
    "service": "debezium-connector-json-geo-",
    "environment": "production",
    "changeId": "da290"
  }
}
EOF
