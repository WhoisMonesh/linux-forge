#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/evt.json
{
  "name": "LEGACY_DRIFT_DA281",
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
