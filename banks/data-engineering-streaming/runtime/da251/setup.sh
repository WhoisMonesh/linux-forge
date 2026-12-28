#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/alert.json
{
  "name": "LEGACY_DRIFT_DA251",
  "config": {
    "topic.prefix": "alert",
    "table.include.list": "public.alert"
  },
  "_meta": {
    "service": "debezium-connector-json-aler",
    "environment": "production",
    "changeId": "da251"
  }
}
EOF
