#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/app.json
{
  "name": "LEGACY_DRIFT_DA253",
  "config": {
    "topic.prefix": "app",
    "table.include.list": "public.app"
  },
  "_meta": {
    "service": "debezium-connector-json-app-",
    "environment": "production",
    "changeId": "da253"
  }
}
EOF
