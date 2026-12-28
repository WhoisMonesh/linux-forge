#!/usr/bin/env bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/graphql.json
{
  "apps": [
    {
      "name": "graphql",
      "instances": "max",
      "exec_mode": "cluster",
      "env": {
        "PORT": 19999
      }
    }
  ],
  "_meta": {
    "service": "pm2-node-cluster-config-grap",
    "environment": "production",
    "changeId": "as236"
  }
}
EOF
