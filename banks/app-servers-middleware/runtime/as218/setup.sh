#!/usr/bin/env bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/crm.json
{
  "apps": [
    {
      "name": "crm",
      "instances": "max",
      "exec_mode": "cluster",
      "env": {
        "PORT": 19999
      }
    }
  ],
  "_meta": {
    "service": "pm2-node-cluster-config-crm-",
    "environment": "production",
    "changeId": "as218"
  }
}
EOF
