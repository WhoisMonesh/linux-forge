#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/meta.json
{
  "name": "LEGACY_DRIFT_DA310",
  "config": {
    "topic.prefix": "meta",
    "table.include.list": "public.meta"
  },
  "_meta": {
    "service": "debezium-connector-json-meta",
    "environment": "production",
    "changeId": "da310"
  }
}
EOF
