#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/dns.json
{
  "name": "LEGACY_DRIFT_DA277",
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
