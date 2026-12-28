#!/usr/bin/env bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/finance.json
{
  "apps": [
    {
      "name": "finance",
      "instances": "max",
      "exec_mode": "cluster",
      "env": {
        "PORT": 19999
      }
    }
  ],
  "_meta": {
    "service": "pm2-node-cluster-config-fina",
    "environment": "production",
    "changeId": "as229"
  }
}
EOF
