#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/mesh.json
{
  "name": "legacy_etl_v1_dag",
  "config": {
    "topic.prefix": "mesh",
    "table.include.list": "public.mesh"
  },
  "_meta": {
    "service": "debezium-connector-json-mesh",
    "environment": "production",
    "changeId": "da309"
  }
}
EOF
