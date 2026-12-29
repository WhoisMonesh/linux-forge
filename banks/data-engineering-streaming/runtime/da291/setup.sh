#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/git.json
{
  "name": "old_pipeline_dag",
  "config": {
    "topic.prefix": "git",
    "table.include.list": "public.git"
  },
  "_meta": {
    "service": "debezium-connector-json-git-",
    "environment": "production",
    "changeId": "da291"
  }
}
EOF
