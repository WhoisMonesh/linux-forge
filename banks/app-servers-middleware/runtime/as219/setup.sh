#!/usr/bin/env bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/dashboard.json
{
  "apps": [
    {
      "name": "dashboard",
      "instances": "max",
      "exec_mode": "cluster",
      "env": {
        "PORT": 19999
      }
    }
  ],
  "_meta": {
    "service": "pm2-node-cluster-config-dash",
    "environment": "production",
    "changeId": "as219"
  }
}
EOF
