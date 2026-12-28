#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/hr.json
{
  "name": "LEGACY_DRIFT_DA297",
  "config": {
    "topic.prefix": "hr",
    "table.include.list": "public.hr"
  },
  "_meta": {
    "service": "debezium-connector-json-hr-c",
    "environment": "production",
    "changeId": "da297"
  }
}
EOF
