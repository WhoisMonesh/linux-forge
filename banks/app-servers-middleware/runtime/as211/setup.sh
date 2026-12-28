#!/usr/bin/env bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/cart.json
{
  "apps": [
    {
      "name": "cart",
      "instances": "max",
      "exec_mode": "cluster",
      "env": {
        "PORT": 19999
      }
    }
  ],
  "_meta": {
    "service": "pm2-node-cluster-config-cart",
    "environment": "production",
    "changeId": "as211"
  }
}
EOF
