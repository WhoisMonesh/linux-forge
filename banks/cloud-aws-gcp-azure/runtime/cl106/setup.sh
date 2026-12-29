#!/usr/bin/env bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/matrix-lifecycle.json
{
  "Rules": [
    {
      "ID": "temp-lifecycle-rule",
      "Status": "Enabled",
      "Expiration": {
        "Days": 90
      }
    }
  ],
  "_meta": {
    "service": "aws-s3-lifecycle-policy-for-",
    "environment": "production",
    "changeId": "cl106"
  }
}
EOF
