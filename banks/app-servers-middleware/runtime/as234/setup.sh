#!/usr/bin/env bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/gateway.json
{
  "apps": [
    {
      "name": "gateway",
      "instances": "max",
      "exec_mode": "cluster",
      "env": {
        "PORT": 19999
      }
    }
  ],
  "_meta": {
    "service": "pm2-node-cluster-config-gate",
    "environment": "production",
    "changeId": "as234"
  }
}
EOF
