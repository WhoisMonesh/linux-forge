#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/fed.json
{
  "name": "LEGACY_DRIFT_DA283",
  "config": {
    "topic.prefix": "fed",
    "table.include.list": "public.fed"
  },
  "_meta": {
    "service": "debezium-connector-json-fed-",
    "environment": "production",
    "changeId": "da283"
  }
}
EOF
