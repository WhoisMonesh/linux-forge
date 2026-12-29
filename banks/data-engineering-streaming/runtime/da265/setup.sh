#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/cart.json
{
  "name": "old_pipeline_dag",
  "config": {
    "topic.prefix": "cart",
    "table.include.list": "public.cart"
  },
  "_meta": {
    "service": "debezium-connector-json-cart",
    "environment": "production",
    "changeId": "da265"
  }
}
EOF
