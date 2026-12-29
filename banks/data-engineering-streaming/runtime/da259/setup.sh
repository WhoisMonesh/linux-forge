#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/bill.json
{
  "name": "old_pipeline_dag",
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
