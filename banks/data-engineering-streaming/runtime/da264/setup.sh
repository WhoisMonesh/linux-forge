#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/calc.json
{
  "name": "LEGACY_DRIFT_DA264",
  "config": {
    "topic.prefix": "calc",
    "table.include.list": "public.calc"
  },
  "_meta": {
    "service": "debezium-connector-json-calc",
    "environment": "production",
    "changeId": "da264"
  }
}
EOF
