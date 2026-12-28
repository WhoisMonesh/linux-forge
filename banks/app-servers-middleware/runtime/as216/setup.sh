#!/usr/bin/env bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/cms.json
{
  "apps": [
    {
      "name": "cms",
      "instances": "max",
      "exec_mode": "cluster",
      "env": {
        "PORT": 19999
      }
    }
  ],
  "_meta": {
    "service": "pm2-node-cluster-config-cms-",
    "environment": "production",
    "changeId": "as216"
  }
}
EOF
