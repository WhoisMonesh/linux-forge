#!/usr/bin/env bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/files.json
{
  "apps": [
    {
      "name": "files",
      "instances": "max",
      "exec_mode": "cluster",
      "env": {
        "PORT": 19999
      }
    }
  ],
  "_meta": {
    "service": "pm2-node-cluster-config-file",
    "environment": "production",
    "changeId": "as228"
  }
}
EOF
