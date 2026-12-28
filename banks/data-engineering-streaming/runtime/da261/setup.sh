#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/boot.json
{
  "name": "LEGACY_DRIFT_DA261",
  "config": {
    "topic.prefix": "boot",
    "table.include.list": "public.boot"
  },
  "_meta": {
    "service": "debezium-connector-json-boot",
    "environment": "production",
    "changeId": "da261"
  }
}
EOF
