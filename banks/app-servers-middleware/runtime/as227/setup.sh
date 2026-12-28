#!/usr/bin/env bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/feed.json
{
  "apps": [
    {
      "name": "feed",
      "instances": "max",
      "exec_mode": "cluster",
      "env": {
        "PORT": 19999
      }
    }
  ],
  "_meta": {
    "service": "pm2-node-cluster-config-feed",
    "environment": "production",
    "changeId": "as227"
  }
}
EOF
