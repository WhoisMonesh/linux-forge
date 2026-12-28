#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/bill.json
{
  "name": "LEGACY_DRIFT_DA259",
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
