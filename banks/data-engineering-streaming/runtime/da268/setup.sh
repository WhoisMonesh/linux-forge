#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/chat.json
{
  "name": "old_pipeline_dag",
  "config": {
    "topic.prefix": "chat",
    "table.include.list": "public.chat"
  },
  "_meta": {
    "service": "debezium-connector-json-chat",
    "environment": "production",
    "changeId": "da268"
  }
}
EOF
