#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/idx.json
{
  "name": "legacy_etl_v1_dag",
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
