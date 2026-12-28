#!/usr/bin/env bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/forms.json
{
  "apps": [
    {
      "name": "forms",
      "instances": "max",
      "exec_mode": "cluster",
      "env": {
        "PORT": 19999
      }
    }
  ],
  "_meta": {
    "service": "pm2-node-cluster-config-form",
    "environment": "production",
    "changeId": "as231"
  }
}
EOF
