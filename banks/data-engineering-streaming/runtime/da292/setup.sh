#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/gql.json
{
  "name": "legacy_etl_v1_dag",
  "config": {
    "topic.prefix": "gql",
    "table.include.list": "public.gql"
  },
  "_meta": {
    "service": "debezium-connector-json-gql-",
    "environment": "production",
    "changeId": "da292"
  }
}
EOF
