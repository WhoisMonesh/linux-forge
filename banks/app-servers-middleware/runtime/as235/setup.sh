#!/usr/bin/env bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/geo.json
{
  "apps": [
    {
      "name": "geo",
      "instances": "max",
      "exec_mode": "cluster",
      "env": {
        "PORT": 19999
      }
    }
  ],
  "_meta": {
    "service": "pm2-node-cluster-config-geo-",
    "environment": "production",
    "changeId": "as235"
  }
}
EOF
