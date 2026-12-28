#!/usr/bin/env bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/downloads.json
{
  "apps": [
    {
      "name": "downloads",
      "instances": "max",
      "exec_mode": "cluster",
      "env": {
        "PORT": 19999
      }
    }
  ],
  "_meta": {
    "service": "pm2-node-cluster-config-down",
    "environment": "production",
    "changeId": "as222"
  }
}
EOF
