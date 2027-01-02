#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/app.json
{
  "name": "legacy_etl_v1_dag",
  "config": {
    "topic.prefix": "app",
    "table.include.list": "public.app"
  },
  "_meta": {
    "service": "debezium-connector-json-app-",
    "environment": "production",
    "changeId": "da253"
  }
}
EOF
