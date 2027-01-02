#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/edge.json
{
  "name": "legacy_etl_v1_dag",
  "config": {
    "topic.prefix": "edge",
    "table.include.list": "public.edge"
  },
  "_meta": {
    "service": "debezium-connector-json-edge",
    "environment": "production",
    "changeId": "da279"
  }
}
EOF
