#!/usr/bin/env bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/identity.json
{
  "apps": [
    {
      "name": "identity",
      "instances": "max",
      "exec_mode": "cluster",
      "env": {
        "PORT": 19999
      }
    }
  ],
  "_meta": {
    "service": "pm2-node-cluster-config-iden",
    "environment": "production",
    "changeId": "as240"
  }
}
EOF
