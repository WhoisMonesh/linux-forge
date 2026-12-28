#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/etl.json
{
  "name": "LEGACY_DRIFT_DA280",
  "config": {
    "topic.prefix": "etl",
    "table.include.list": "public.etl"
  },
  "_meta": {
    "service": "debezium-connector-json-etl-",
    "environment": "production",
    "changeId": "da280"
  }
}
EOF
