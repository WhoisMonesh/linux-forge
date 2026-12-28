#!/usr/bin/env bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/data.json
{
  "apps": [
    {
      "name": "data",
      "instances": "max",
      "exec_mode": "cluster",
      "env": {
        "PORT": 19999
      }
    }
  ],
  "_meta": {
    "service": "pm2-node-cluster-config-data",
    "environment": "production",
    "changeId": "as220"
  }
}
EOF
