#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/cron.json
{
  "name": "LEGACY_DRIFT_DA274",
  "config": {
    "topic.prefix": "cron",
    "table.include.list": "public.cron"
  },
  "_meta": {
    "service": "debezium-connector-json-cron",
    "environment": "production",
    "changeId": "da274"
  }
}
EOF
