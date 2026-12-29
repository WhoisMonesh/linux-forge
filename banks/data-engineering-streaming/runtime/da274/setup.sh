#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/cron.json
{
  "name": "old_pipeline_dag",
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
