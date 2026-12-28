#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/cli.json
{
  "name": "LEGACY_DRIFT_DA270",
  "config": {
    "topic.prefix": "cli",
    "table.include.list": "public.cli"
  },
  "_meta": {
    "service": "debezium-connector-json-cli-",
    "environment": "production",
    "changeId": "da270"
  }
}
EOF
