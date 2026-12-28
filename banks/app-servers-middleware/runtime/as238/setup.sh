#!/usr/bin/env bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/helpdesk.json
{
  "apps": [
    {
      "name": "helpdesk",
      "instances": "max",
      "exec_mode": "cluster",
      "env": {
        "PORT": 19999
      }
    }
  ],
  "_meta": {
    "service": "pm2-node-cluster-config-help",
    "environment": "production",
    "changeId": "as238"
  }
}
EOF
