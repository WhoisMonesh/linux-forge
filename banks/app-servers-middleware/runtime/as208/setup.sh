#!/usr/bin/env bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/billing.json
{
  "apps": [
    {
      "name": "billing",
      "instances": "max",
      "exec_mode": "cluster",
      "env": {
        "PORT": 19999
      }
    }
  ],
  "_meta": {
    "service": "pm2-node-cluster-config-bill",
    "environment": "production",
    "changeId": "as208"
  }
}
EOF
