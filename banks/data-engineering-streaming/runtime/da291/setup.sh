#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/git.json
{
  "name": "legacy_etl_v1_dag",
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
