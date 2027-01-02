#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/dns.json
{
  "name": "legacy_etl_v1_dag",
  "config": {
    "topic.prefix": "dns",
    "table.include.list": "public.dns"
  },
  "_meta": {
    "service": "debezium-connector-json-dns-",
    "environment": "production",
    "changeId": "da277"
  }
}
EOF
