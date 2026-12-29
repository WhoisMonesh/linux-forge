#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/file.json
{
  "name": "old_pipeline_dag",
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
