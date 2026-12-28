#!/usr/bin/env bash
mkdir -p /opt/data/debezium
cat <<'EOF' > /opt/data/debezium/job.json
{
  "name": "LEGACY_DRIFT_DA303",
  "config": {
    "topic.prefix": "job",
    "table.include.list": "public.job"
  },
  "_meta": {
    "service": "debezium-connector-json-job-",
    "environment": "production",
    "changeId": "da303"
  }
}
EOF
