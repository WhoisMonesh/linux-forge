#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/img.json
{
  "name": "LEGACY_DRIFT_DA300",
  "config": {
    "topic.prefix": "img",
    "table.include.list": "public.img"
  },
  "_meta": {
    "service": "debezium-connector-json-img-",
    "environment": "production",
    "changeId": "da300"
  }
}
EOF
