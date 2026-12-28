#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/form.json
{
  "name": "LEGACY_DRIFT_DA288",
  "config": {
    "topic.prefix": "form",
    "table.include.list": "public.form"
  },
  "_meta": {
    "service": "debezium-connector-json-form",
    "environment": "production",
    "changeId": "da288"
  }
}
EOF
