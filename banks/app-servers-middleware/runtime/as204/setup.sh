#!/usr/bin/env bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/api.json
{
  "apps": [
    {
      "name": "api",
      "instances": "max",
      "exec_mode": "cluster",
      "env": {
        "PORT": 19999
      }
    }
  ],
  "_meta": {
    "service": "pm2-node-cluster-config-api-",
    "environment": "production",
    "changeId": "as204"
  }
}
EOF
