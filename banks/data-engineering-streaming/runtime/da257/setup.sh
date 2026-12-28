#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/bak.json
{
  "name": "LEGACY_DRIFT_DA257",
  "config": {
    "topic.prefix": "bak",
    "table.include.list": "public.bak"
  },
  "_meta": {
    "service": "debezium-connector-json-bak-",
    "environment": "production",
    "changeId": "da257"
  }
}
EOF
