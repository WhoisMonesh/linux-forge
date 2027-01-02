#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/flow.json
{
  "name": "legacy_etl_v1_dag",
  "config": {
    "topic.prefix": "flow",
    "table.include.list": "public.flow"
  },
  "_meta": {
    "service": "debezium-connector-json-flow",
    "environment": "production",
    "changeId": "da287"
  }
}
EOF
