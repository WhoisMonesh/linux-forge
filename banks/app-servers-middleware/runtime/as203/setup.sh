#!/usr/bin/env bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/analytics.json
{
  "apps": [
    {
      "name": "analytics",
      "instances": "max",
      "exec_mode": "cluster",
      "env": {
        "PORT": 19999
      }
    }
  ],
  "_meta": {
    "service": "pm2-node-cluster-config-anal",
    "environment": "production",
    "changeId": "as203"
  }
}
EOF
