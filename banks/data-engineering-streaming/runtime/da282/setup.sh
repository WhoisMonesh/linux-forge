#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/exp.json
{
  "name": "LEGACY_DRIFT_DA282",
  "config": {
    "topic.prefix": "exp",
    "table.include.list": "public.exp"
  },
  "_meta": {
    "service": "debezium-connector-json-exp-",
    "environment": "production",
    "changeId": "da282"
  }
}
EOF
