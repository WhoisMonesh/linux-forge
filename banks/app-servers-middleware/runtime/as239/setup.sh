#!/usr/bin/env bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/hr.json
{
  "apps": [
    {
      "name": "hr",
      "instances": "max",
      "exec_mode": "cluster",
      "env": {
        "PORT": 19999
      }
    }
  ],
  "_meta": {
    "service": "pm2-node-cluster-config-hr-p",
    "environment": "production",
    "changeId": "as239"
  }
}
EOF
