#!/usr/bin/env bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/auth.json
{
  "apps": [
    {
      "name": "auth",
      "instances": "max",
      "exec_mode": "cluster",
      "env": {
        "PORT": 19999
      }
    }
  ],
  "_meta": {
    "service": "pm2-node-cluster-config-auth",
    "environment": "production",
    "changeId": "as207"
  }
}
EOF
