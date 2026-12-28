#!/usr/bin/env bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/assets.json
{
  "apps": [
    {
      "name": "assets",
      "instances": "max",
      "exec_mode": "cluster",
      "env": {
        "PORT": 19999
      }
    }
  ],
  "_meta": {
    "service": "pm2-node-cluster-config-asse",
    "environment": "production",
    "changeId": "as205"
  }
}
EOF
