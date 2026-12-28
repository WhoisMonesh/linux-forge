#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/fw.json
{
  "name": "LEGACY_DRIFT_DA289",
  "config": {
    "topic.prefix": "fw",
    "table.include.list": "public.fw"
  },
  "_meta": {
    "service": "debezium-connector-json-fw-c",
    "environment": "production",
    "changeId": "da289"
  }
}
EOF
