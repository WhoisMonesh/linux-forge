#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/log.json
{
  "name": "LEGACY_DRIFT_DA306",
  "config": {
    "topic.prefix": "log",
    "table.include.list": "public.log"
  },
  "_meta": {
    "service": "debezium-connector-json-log-",
    "environment": "production",
    "changeId": "da306"
  }
}
EOF
