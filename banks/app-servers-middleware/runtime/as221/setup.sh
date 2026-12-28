#!/usr/bin/env bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/docs.json
{
  "apps": [
    {
      "name": "docs",
      "instances": "max",
      "exec_mode": "cluster",
      "env": {
        "PORT": 19999
      }
    }
  ],
  "_meta": {
    "service": "pm2-node-cluster-config-docs",
    "environment": "production",
    "changeId": "as221"
  }
}
EOF
