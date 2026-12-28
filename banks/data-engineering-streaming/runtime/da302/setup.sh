#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/inv.json
{
  "name": "LEGACY_DRIFT_DA302",
  "config": {
    "topic.prefix": "inv",
    "table.include.list": "public.inv"
  },
  "_meta": {
    "service": "debezium-connector-json-inv-",
    "environment": "production",
    "changeId": "da302"
  }
}
EOF
