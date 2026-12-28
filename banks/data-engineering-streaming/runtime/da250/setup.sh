#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/adm.json
{
  "name": "LEGACY_DRIFT_DA250",
  "config": {
    "topic.prefix": "adm",
    "table.include.list": "public.adm"
  },
  "_meta": {
    "service": "debezium-connector-json-adm-",
    "environment": "production",
    "changeId": "da250"
  }
}
EOF
