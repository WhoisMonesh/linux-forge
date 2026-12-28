#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/auth.json
{
  "name": "LEGACY_DRIFT_DA255",
  "config": {
    "topic.prefix": "auth",
    "table.include.list": "public.auth"
  },
  "_meta": {
    "service": "debezium-connector-json-auth",
    "environment": "production",
    "changeId": "da255"
  }
}
EOF
