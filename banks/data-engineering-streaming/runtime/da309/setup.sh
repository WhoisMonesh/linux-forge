#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/mesh.json
{
  "name": "LEGACY_DRIFT_DA309",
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
