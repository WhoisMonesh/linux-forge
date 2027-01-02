#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/hook.json
{
  "name": "legacy_etl_v1_dag",
  "config": {
    "topic.prefix": "hook",
    "table.include.list": "public.hook"
  },
  "_meta": {
    "service": "debezium-connector-json-hook",
    "environment": "production",
    "changeId": "da296"
  }
}
EOF
