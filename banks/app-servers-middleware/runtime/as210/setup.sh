#!/usr/bin/env bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/booking.json
{
  "apps": [
    {
      "name": "booking",
      "instances": "max",
      "exec_mode": "cluster",
      "env": {
        "PORT": 19999
      }
    }
  ],
  "_meta": {
    "service": "pm2-node-cluster-config-book",
    "environment": "production",
    "changeId": "as210"
  }
}
EOF
