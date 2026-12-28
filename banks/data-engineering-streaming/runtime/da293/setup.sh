#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/grpc.json
{
  "name": "LEGACY_DRIFT_DA293",
  "config": {
    "topic.prefix": "grpc",
    "table.include.list": "public.grpc"
  },
  "_meta": {
    "service": "debezium-connector-json-grpc",
    "environment": "production",
    "changeId": "da293"
  }
}
EOF
