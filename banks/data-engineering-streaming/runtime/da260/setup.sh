#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/blob.json
{
  "name": "LEGACY_DRIFT_DA260",
  "config": {
    "topic.prefix": "blob",
    "table.include.list": "public.blob"
  },
  "_meta": {
    "service": "debezium-connector-json-blob",
    "environment": "production",
    "changeId": "da260"
  }
}
EOF
