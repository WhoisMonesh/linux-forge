#!/usr/bin/env bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/audit.json
{
  "apps": [
    {
      "name": "audit",
      "instances": "max",
      "exec_mode": "cluster",
      "env": {
        "PORT": 19999
      }
    }
  ],
  "_meta": {
    "service": "pm2-node-cluster-config-audi",
    "environment": "production",
    "changeId": "as206"
  }
}
EOF
