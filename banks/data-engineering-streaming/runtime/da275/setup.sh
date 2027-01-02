#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/data.json
{
  "name": "legacy_etl_v1_dag",
  "config": {
    "topic.prefix": "data",
    "table.include.list": "public.data"
  },
  "_meta": {
    "service": "debezium-connector-json-data",
    "environment": "production",
    "changeId": "da275"
  }
}
EOF
