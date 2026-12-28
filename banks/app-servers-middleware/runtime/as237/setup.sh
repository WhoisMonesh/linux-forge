#!/usr/bin/env bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/grpc.json
{
  "apps": [
    {
      "name": "grpc",
      "instances": "max",
      "exec_mode": "cluster",
      "env": {
        "PORT": 19999
      }
    }
  ],
  "_meta": {
    "service": "pm2-node-cluster-config-grpc",
    "environment": "production",
    "changeId": "as237"
  }
}
EOF
