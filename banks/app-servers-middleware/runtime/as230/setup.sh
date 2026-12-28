#!/usr/bin/env bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/flags.json
{
  "apps": [
    {
      "name": "flags",
      "instances": "max",
      "exec_mode": "cluster",
      "env": {
        "PORT": 19999
      }
    }
  ],
  "_meta": {
    "service": "pm2-node-cluster-config-flag",
    "environment": "production",
    "changeId": "as230"
  }
}
EOF
