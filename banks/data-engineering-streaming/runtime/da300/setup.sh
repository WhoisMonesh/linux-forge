#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/img.json
{
  "name": "legacy_etl_v1_dag",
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
