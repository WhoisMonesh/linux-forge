#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/cert.json
{
  "name": "legacy_etl_v1_dag",
  "config": {
    "topic.prefix": "cert",
    "table.include.list": "public.cert"
  },
  "_meta": {
    "service": "debezium-connector-json-cert",
    "environment": "production",
    "changeId": "da267"
  }
}
EOF
