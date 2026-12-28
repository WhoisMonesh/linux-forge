#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/acct.json
{
  "name": "LEGACY_DRIFT_DA249",
  "config": {
    "topic.prefix": "acct",
    "table.include.list": "public.acct"
  },
  "_meta": {
    "service": "debezium-connector-json-acct",
    "environment": "production",
    "changeId": "da249"
  }
}
EOF
