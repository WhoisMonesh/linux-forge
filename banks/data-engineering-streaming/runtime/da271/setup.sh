#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/cms.json
{
  "name": "old_pipeline_dag",
  "config": {
    "topic.prefix": "cms",
    "table.include.list": "public.cms"
  },
  "_meta": {
    "service": "debezium-connector-json-cms-",
    "environment": "production",
    "changeId": "da271"
  }
}
EOF
