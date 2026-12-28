#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/cache.json
{
  "name": "LEGACY_DRIFT_DA263",
  "config": {
    "topic.prefix": "cache",
    "table.include.list": "public.cache"
  },
  "_meta": {
    "service": "debezium-connector-json-cach",
    "environment": "production",
    "changeId": "da263"
  }
}
EOF
