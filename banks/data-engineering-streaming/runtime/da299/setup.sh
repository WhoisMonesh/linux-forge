#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/idx.json
{
  "name": "LEGACY_DRIFT_DA299",
  "config": {
    "topic.prefix": "idx",
    "table.include.list": "public.idx"
  },
  "_meta": {
    "service": "debezium-connector-json-idx-",
    "environment": "production",
    "changeId": "da299"
  }
}
EOF
