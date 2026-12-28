#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/crm.json
{
  "name": "LEGACY_DRIFT_DA273",
  "config": {
    "topic.prefix": "crm",
    "table.include.list": "public.crm"
  },
  "_meta": {
    "service": "debezium-connector-json-crm-",
    "environment": "production",
    "changeId": "da273"
  }
}
EOF
