#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/evt.json
{
  "name": "legacy_etl_v1_dag",
  "config": {
    "topic.prefix": "evt",
    "table.include.list": "public.evt"
  },
  "_meta": {
    "service": "debezium-connector-json-evt-",
    "environment": "production",
    "changeId": "da281"
  }
}
EOF
