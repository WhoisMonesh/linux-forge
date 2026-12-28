#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/ci.json
{
  "name": "LEGACY_DRIFT_DA269",
  "config": {
    "topic.prefix": "ci",
    "table.include.list": "public.ci"
  },
  "_meta": {
    "service": "debezium-connector-json-ci-c",
    "environment": "production",
    "changeId": "da269"
  }
}
EOF
