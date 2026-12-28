#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/flow.json
{
  "name": "LEGACY_DRIFT_DA287",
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
