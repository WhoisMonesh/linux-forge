#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/bill.json
{
  "name": "legacy_etl_v1_dag",
  "config": {
    "topic.prefix": "bill",
    "table.include.list": "public.bill"
  },
  "_meta": {
    "service": "debezium-connector-json-bill",
    "environment": "production",
    "changeId": "da259"
  }
}
EOF
