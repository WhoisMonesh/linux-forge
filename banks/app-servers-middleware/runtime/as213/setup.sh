#!/usr/bin/env bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/cdn.json
{
  "apps": [
    {
      "name": "cdn",
      "instances": "max",
      "exec_mode": "cluster",
      "env": {
        "PORT": 19999
      }
    }
  ],
  "_meta": {
    "service": "pm2-node-cluster-config-cdn-",
    "environment": "production",
    "changeId": "as213"
  }
}
EOF
