#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/batch.json
{
  "name": "LEGACY_DRIFT_DA258",
  "config": {
    "topic.prefix": "batch",
    "table.include.list": "public.batch"
  },
  "_meta": {
    "service": "debezium-connector-json-batc",
    "environment": "production",
    "changeId": "da258"
  }
}
EOF
