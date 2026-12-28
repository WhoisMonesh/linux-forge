#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/api.json
{
  "name": "LEGACY_DRIFT_DA252",
  "config": {
    "topic.prefix": "api",
    "table.include.list": "public.api"
  },
  "_meta": {
    "service": "debezium-connector-json-api-",
    "environment": "production",
    "changeId": "da252"
  }
}
EOF
