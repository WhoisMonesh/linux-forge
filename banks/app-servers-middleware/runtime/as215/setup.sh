#!/usr/bin/env bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/checkout.json
{
  "apps": [
    {
      "name": "checkout",
      "instances": "max",
      "exec_mode": "cluster",
      "env": {
        "PORT": 19999
      }
    }
  ],
  "_meta": {
    "service": "pm2-node-cluster-config-chec",
    "environment": "production",
    "changeId": "as215"
  }
}
EOF
