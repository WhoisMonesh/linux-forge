#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/db.json
{
  "name": "legacy_etl_v1_dag",
  "config": {
    "topic.prefix": "db",
    "table.include.list": "public.db"
  },
  "_meta": {
    "service": "debezium-connector-json-db-c",
    "environment": "production",
    "changeId": "da276"
  }
}
EOF
