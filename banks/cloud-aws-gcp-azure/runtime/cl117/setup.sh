#!/usr/bin/env bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/orbit-lifecycle.json
{
  "Rules": [
    {
      "ID": "LEGACY_DRIFT_CL117",
      "Status": "Enabled",
      "Expiration": {
        "Days": 90
      }
    }
  ],
  "_meta": {
    "service": "aws-s3-lifecycle-policy-for-",
    "environment": "production",
    "changeId": "cl117"
  }
}
EOF
