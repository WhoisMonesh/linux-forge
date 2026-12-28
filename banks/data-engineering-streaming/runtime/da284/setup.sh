#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/file.json
{
  "name": "LEGACY_DRIFT_DA284",
  "config": {
    "topic.prefix": "file",
    "table.include.list": "public.file"
  },
  "_meta": {
    "service": "debezium-connector-json-file",
    "environment": "production",
    "changeId": "da284"
  }
}
EOF
