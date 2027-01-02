#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/key.json
{
  "name": "legacy_etl_v1_dag",
  "config": {
    "topic.prefix": "key",
    "table.include.list": "public.key"
  },
  "_meta": {
    "service": "debezium-connector-json-key-",
    "environment": "production",
    "changeId": "da304"
  }
}
EOF
