#!/usr/bin/env bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/forum.json
{
  "apps": [
    {
      "name": "forum",
      "instances": "max",
      "exec_mode": "cluster",
      "env": {
        "PORT": 19999
      }
    }
  ],
  "_meta": {
    "service": "pm2-node-cluster-config-foru",
    "environment": "production",
    "changeId": "as232"
  }
}
EOF
