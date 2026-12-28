#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/git.json
{
  "name": "LEGACY_DRIFT_DA291",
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
