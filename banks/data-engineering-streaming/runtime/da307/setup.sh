#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/mail.json
{
  "name": "LEGACY_DRIFT_DA307",
  "config": {
    "topic.prefix": "mail",
    "table.include.list": "public.mail"
  },
  "_meta": {
    "service": "debezium-connector-json-mail",
    "environment": "production",
    "changeId": "da307"
  }
}
EOF
