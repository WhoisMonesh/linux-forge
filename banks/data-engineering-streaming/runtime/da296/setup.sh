#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/hook.json
{
  "name": "LEGACY_DRIFT_DA296",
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
