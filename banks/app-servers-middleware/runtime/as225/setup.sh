#!/usr/bin/env bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/events.json
{
  "apps": [
    {
      "name": "events",
      "instances": "max",
      "exec_mode": "cluster",
      "env": {
        "PORT": 19999
      }
    }
  ],
  "_meta": {
    "service": "pm2-node-cluster-config-even",
    "environment": "production",
    "changeId": "as225"
  }
}
EOF
