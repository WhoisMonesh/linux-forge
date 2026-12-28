#!/usr/bin/env bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/erp.json
{
  "apps": [
    {
      "name": "erp",
      "instances": "max",
      "exec_mode": "cluster",
      "env": {
        "PORT": 19999
      }
    }
  ],
  "_meta": {
    "service": "pm2-node-cluster-config-erp-",
    "environment": "production",
    "changeId": "as224"
  }
}
EOF
