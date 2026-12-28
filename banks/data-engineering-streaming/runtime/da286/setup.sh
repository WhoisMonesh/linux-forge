#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/flag.json
{
  "name": "LEGACY_DRIFT_DA286",
  "config": {
    "topic.prefix": "flag",
    "table.include.list": "public.flag"
  },
  "_meta": {
    "service": "debezium-connector-json-flag",
    "environment": "production",
    "changeId": "da286"
  }
}
EOF
