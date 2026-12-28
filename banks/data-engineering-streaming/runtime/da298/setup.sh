#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/iam.json
{
  "name": "LEGACY_DRIFT_DA298",
  "config": {
    "topic.prefix": "iam",
    "table.include.list": "public.iam"
  },
  "_meta": {
    "service": "debezium-connector-json-iam-",
    "environment": "production",
    "changeId": "da298"
  }
}
EOF
